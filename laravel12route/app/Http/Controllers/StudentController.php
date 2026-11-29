<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class StudentController extends Controller
{
    public function index(){
        return "Data coming from Controller via index method";
    }

    public function view($id){
        return "Data with parameter and id is $id";
    }
}
