<?php

namespace App\Http\Controllers\College\Admin;

use App\Http\Controllers\Controller;
use App\Models\Application;
use App\Models\Course;
use App\Models\Department;
use App\Models\Student;
use App\Models\Teacher;
use Inertia\Inertia;

class DashboardController extends Controller
{
    public function __invoke()
    {
        return Inertia::render('College/Admin/Dashboard', [
            'counts' => [
                'students' => Student::count(),
                'teachers' => Teacher::count(),
                'courses' => Course::count(),
                'pending_applications' => Application::where('status', 'pending')->count(),
            ],
            'recentApplications' => Application::with('department:id,name')->latest()->take(6)->get(),
            'byDepartment' => Department::withCount('students')->orderByDesc('students_count')->take(6)->get(['id', 'name']),
        ]);
    }
}
