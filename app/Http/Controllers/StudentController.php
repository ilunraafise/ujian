<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use App\Exports\StudentsExport;
use Maatwebsite\Excel\Facades\Excel;

class StudentController extends Controller
{
    public function index(Request $request)
    {
        // Ambil parameter filter kelas
        $class = $request->input('class');
        $search = $request->input('search');

        // Query user dengan role 'student'
        $query = User::role('student');

        
        if ($class) {
            $query->where('class', $class);
        }

        if ($search) {
            $query->where(function ($q) use ($search){
                $q->where('name', 'like', '%' . $search .  '%')
                ->orWhere('email', 'like', '%' . $search .  '%');
            });
        }

        $students = $query->get();

        return view('admin.students.student', compact('students', 'class', 'search'));
    }

    public function export(Request $request)
    {
        $class = $request->input('class');
        $search = $request->input('search');

        return Excel::download(new StudentsExport($class, $search), 'students-emails.xlsx');
    }
}
