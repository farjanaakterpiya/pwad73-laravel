<?php

namespace App\Http\Controllers\College\Teacher;

use App\Http\Controllers\Controller;
use App\Models\Course;
use App\Models\Student;
use App\Models\Teacher;
use Illuminate\Http\Request;
use Inertia\Inertia;

class DashboardController extends Controller
{
    public function __invoke(Request $request)
    {
        $teacher = Teacher::where('user_id', $request->user()->id)->first();

        $courses = Course::where('teacher_id', $teacher?->id ?? 0)->orderBy('code')->get()->map(fn ($c) => [
            'id' => $c->id, 'code' => $c->code, 'title' => $c->title, 'semester' => $c->semester,
            'students' => Student::where('department_id', $c->department_id)->where('semester', $c->semester)->where('status', 'active')->count(),
        ]);

        return Inertia::render('College/Teacher/Dashboard', ['teacher' => $teacher, 'courses' => $courses]);
    }
}
