<?php

namespace App\Http\Controllers;

use App\Models\Course;
use App\Models\CourseAnswer;
use App\Models\CourseQuestion;
use App\Models\StudentAnswer;
use Illuminate\Auth\Events\Validated;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class StudentAnswerController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request, Course $course, CourseQuestion $question)
    {
        $validated = $request->validate([
            'answer_id' => 'nullable|exists:course_answers,id',
        ]);

        $selectedAnswer = null;

        if (isset($validated['answer_id'])) {
            $selectedAnswer = CourseAnswer::find($validated['answer_id']);

            if ($selectedAnswer && $selectedAnswer->course_question_id != $question->id) {
                throw ValidationException::withMessages([
                    'system_error' => ['Jawaban tidak cocok dengan pertanyaan.'],
                ]);
            }
        }

        // ✅ FIX: Pastikan $answerValue selalu terisi sebelum dipakai
        $answerValue = 'wrong';
        if ($selectedAnswer && $selectedAnswer->is_correct) {
            $answerValue = 'correct';
        }

        // ✅ Pakai updateOrCreate agar update kalau sudah ada
        StudentAnswer::updateOrCreate(
            [
                'user_id' => Auth::id(),
                'course_question_id' => $question->id,
            ],
            [
                'answer_id' => $selectedAnswer ? $selectedAnswer->id : null,
                'answer' => $answerValue,
            ]
        );

        // NEXT
        $nextQuestion = CourseQuestion::where('course_id', $course->id)
            ->where('id', '>', $question->id)
            ->orderBy('id', 'asc')
            ->first();

        if ($nextQuestion) {
            return redirect()->route('dashboard.learning.course', [
                'course' => $course->id,
                'question' => $nextQuestion->id,
            ]);
        }

        return redirect()->route('dashboard.learning.finished.course', [
            'course' => $course->id,
        ]);
    }




    /**
     * Display the specified resource.
     */
    public function show(StudentAnswer $studentAnswer)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(StudentAnswer $studentAnswer)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, StudentAnswer $studentAnswer)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(StudentAnswer $studentAnswer)
    {
        //
    }
}
