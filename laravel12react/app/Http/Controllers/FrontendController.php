<?php

namespace App\Http\Controllers;

use App\Models\Student;


use Illuminate\Http\Request;
use Inertia\Inertia;

class FrontendController extends Controller
{
    public function home(){
        $data['students'] = Student::all();
        $data['title'] = "Home page"; 
        $data['msg'] = "Today's pitha was too good";
        $data['pithas'] = ['Vapa pitha', 'pathi shapta', 'puli pitha'];
        return Inertia::render('Home', $data);
    }
}
