<?php

use App\Http\Controllers\StudentController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return "Hello";
});

Route::get('/students', function () {
    return "Hello student";
});

Route::get('/student/{id}/{name}', function ($id,$name = 'Guest') {
    return "Hello student with Id' .$id . $name";
});

Route::get('/home', function () {
    return view('home');
});

Route::get('/students',[StudentController::class, 'index']);
Route::get('/students/{id}',[StudentController::class, 'view'])->name('view');


