<?php

use App\Http\Controllers\StudentController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/student', [StudentController::class, 'index']);
Route::get('/student/create', [StudentController::class, 'create'])->name('studentnew');
Route::get('/student/store', [StudentController::class, 'store'])->name('student.store');

