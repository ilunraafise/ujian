<?php

namespace App\Http\Controllers;

use App\Models\Course;
use App\Models\CourseQuestion;
use App\Models\StudentAnswer;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class LearningController extends Controller
{
    public function index() {
        $user = Auth::user();

        $my_courses = $user->courses()->with('category')->orderBy('id', 'DESC')->get();

        foreach($my_courses as $course){
            $totalQuestionsCount = $course->questions()->count();

            $answeredQuestionsCount = StudentAnswer::where('user_id', $user->id)
            ->whereHas('question', function($query) use ($course){
                $query->where('course_id', $course->id);
            })->distinct()->count('course_question_id');

            if($answeredQuestionsCount < $totalQuestionsCount){
                $firstUnansweredQuestion = CourseQuestion::where('course_id', $course->id)
                ->whereNotIn('id', function($query) use ($user){
                    $query->select('course_question_id')->from('student_answers')
                    ->where('user_id', $user->id);
                })->orderBy('id', 'asc')->first();

                $course->nextQuestionId = $firstUnansweredQuestion ? $firstUnansweredQuestion : Null;
            }

            else {
                $course->nextQuestionId = null;
            }
        }

        return view('student.courses.index', [
            'my_courses' => $my_courses,
        ]);
    }

    public function learning(Course $course, $question)
    {
        $user = Auth::user();

        // Cek siswa terdaftar di course
        $isEnrolled = $user->courses()->where('course_id', $course->id)->exists();
        if (!$isEnrolled) abort(404);

        // Ambil soal saat ini
        $currentQuestion = CourseQuestion::where('course_id', $course->id)
            ->where('id', $question)
            ->firstOrFail();

        // Ambil ID soal pertama & soal terakhir
        $firstQuestionId = CourseQuestion::where('course_id', $course->id)
            ->orderBy('id', 'asc')
            ->first()
            ->id;

        $lastQuestionId = CourseQuestion::where('course_id', $course->id)
            ->orderBy('id', 'desc')
            ->first()
            ->id;

        // Cek apakah soal ini soal pertama
        $is_first_question = ($currentQuestion->id == $firstQuestionId);

        // Cek apakah soal ini soal terakhir
        $is_last_question = ($currentQuestion->id == $lastQuestionId);

        // Ambil jawaban siswa utk soal ini
        $studentAnswer = StudentAnswer::where('user_id', $user->id)
            ->where('course_question_id', $currentQuestion->id)
            ->first();

        // Hitung nomor soal ke-
        $questionNumber = CourseQuestion::where('course_id', $course->id)
            ->where('id', '<=', $currentQuestion->id)
            ->count();

        // Hitung total soal di course
        $totalQuestions = CourseQuestion::where('course_id', $course->id)->count();

        return view('student.courses.learning', [
            'course' => $course,
            'question' => $currentQuestion,
            'studentAnswer' => $studentAnswer,
            'is_first_question' => $is_first_question,
            'is_last_question' => $is_last_question,
            'questionNumber' => $questionNumber,
            'totalQuestions' => $totalQuestions,
        ]);
    }



    public function learning_finished(Course $course){
        return view('student.courses.learning_finished', [
            'course' => $course,
        ]);
    }

    public function learning_rapport(Course $course) {

        $userId = Auth::id();

        $studentAnswers = StudentAnswer::with('question')
        ->whereHas('question', function($query) use ($course){
            $query->where('course_id', $course->id);
        })->where('user_id', $userId)->get();

        $totalQuestions = CourseQuestion::where('course_id', $course->id)->count();
        $correctAnswersCount = $studentAnswers->where('answer', 'correct')->count();
        $score = ($correctAnswersCount / $totalQuestions) * 100;
        $formattedScore = number_format($score, 2);
        $passed = $correctAnswersCount == $totalQuestions;
        

        return view('student.courses.learning_rapport', [
            'passed' => $passed,
            'score' => $formattedScore,
            'course' => $course,
            'studentAnswers' => $studentAnswers,
            'totalQuestions' => $totalQuestions,
            'correctAnswersCount' => $correctAnswersCount,
        ]);
    }

}
