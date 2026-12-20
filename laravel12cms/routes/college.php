<?php

use App\Http\Controllers\College\Admin;
use App\Http\Controllers\College\ApplicationController;
use App\Http\Controllers\College\ContactController;
use App\Http\Controllers\College\DashboardRedirectController;
use App\Http\Controllers\College\PageController;
use App\Http\Controllers\College\Student\PortalController;
use App\Http\Controllers\College\Teacher;
use Illuminate\Support\Facades\Route;

/* ---------- Public website ---------- */
Route::get('/', [PageController::class, 'home'])->name('college.home');
Route::get('/about', [PageController::class, 'about']);
Route::get('/departments', [PageController::class, 'departments']);
Route::get('/departments/{slug}', [PageController::class, 'department']);
Route::get('/courses', [PageController::class, 'courses']);
Route::get('/faculty', [PageController::class, 'faculty']);
Route::get('/admissions', [PageController::class, 'admissions']);
Route::post('/admissions', [ApplicationController::class, 'store'])->middleware('throttle:10,1');
Route::get('/notices', [PageController::class, 'notices']);
Route::get('/notices/{slug}', [PageController::class, 'notice']);
Route::get('/events', [PageController::class, 'events']);
Route::get('/gallery', [PageController::class, 'gallery']);
Route::get('/contact', [PageController::class, 'contact']);
Route::post('/contact', [ContactController::class, 'store'])->middleware('throttle:10,1');

/* ---------- Authenticated area ---------- */
Route::middleware('auth')->group(function () {
    // Delete the starter kit's own /dashboard route so this one (role based redirect) is used.
    Route::get('/dashboard', DashboardRedirectController::class)->name('dashboard');

    // Admin panel
    Route::middleware('role:admin')->prefix('admin')->group(function () {
        Route::get('/', Admin\DashboardController::class);
        foreach ([
            'departments' => Admin\DepartmentController::class,
            'courses' => Admin\CourseController::class,
            'teachers' => Admin\TeacherController::class,
            'students' => Admin\StudentController::class,
            'fees' => Admin\FeeController::class,
            'notices' => Admin\NoticeController::class,
            'events' => Admin\EventController::class,
        ] as $uri => $controller) {
            Route::resource($uri, $controller)->only(['index', 'store', 'update', 'destroy']);
        }
        Route::resource('applications', Admin\ApplicationController::class)->only(['index', 'update', 'destroy']);
    });

    // Teacher panel (admins may use the attendance / marks screens too)
    Route::prefix('teacher')->group(function () {
        Route::get('/', Teacher\DashboardController::class)->middleware('role:teacher');
        Route::middleware('role:teacher,admin')->group(function () {
            Route::get('/attendance', [Teacher\RosterController::class, 'attendance']);
            Route::post('/attendance', [Teacher\RosterController::class, 'saveAttendance']);
            Route::get('/marks', [Teacher\RosterController::class, 'marks']);
            Route::post('/marks', [Teacher\RosterController::class, 'saveMarks']);
        });
    });

    // Student portal
    Route::middleware('role:student')->prefix('student')->group(function () {
        Route::get('/', [PortalController::class, 'dashboard']);
        Route::get('/results', [PortalController::class, 'results']);
        Route::get('/attendance', [PortalController::class, 'attendance']);
        Route::get('/fees', [PortalController::class, 'fees']);
    });
});
