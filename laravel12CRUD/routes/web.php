<?php

use App\Http\Controllers\StudentController;
use App\Http\Controllers\TeacherController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/student', [StudentController::class, 'index']);
Route::get('/student/create', [StudentController::class, 'create'])->name('studentnew');
Route::post('/student/store', [StudentController::class, 'store'])->name('student.store');
Route::post('/student/destroy/{id}', [StudentController::class, 'destroy'])->name('student.delete');
Route::get('/student/edit/{id}', [StudentController::class, 'edit'])->name('student.edit');
Route::post('/student/update/{id}', [StudentController::class, 'update'])->name('student.update');


                    // !--Teacher-->

Route::get('/teacher', [TeacherController::class, 'index']);
Route::get('/teacher/create', [TeacherController::class, 'create'])->name('teachernew');
Route::post('/teacher/store', [TeacherController::class, 'store'])->name('teacher.store');
Route::post('/teacher/destroy/{id}', [TeacherController::class, 'destroy'])->name('teacher.delete');
Route::get('/teacher/edit/{id}', [TeacherController::class, 'edit'])->name('teacher.edit');
Route::post('/teacher/update/{id}', [TeacherController::class, 'update'])->name('teacher.update');

