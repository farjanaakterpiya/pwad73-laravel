<?php

namespace App\Http\Controllers;

use App\Models\Teacher;
use Illuminate\Http\Request;


class TeacherController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $data ['teachers'] = Teacher::all();
        $data['title'] = "Teacher List";
        return view('teacher/index',$data);
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
       return view('teacher/create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $teacher = new Teacher;
        $teacher->create([
         'name' => $request->name,
        'email' => $request->email,
        'phone' => $request->phone,
        'subject' => $request->subject,
        ]);
        
        //$teacher->save();
        return redirect('/teacher');
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Teacher $teacher,$id)
    {
        //dd($id);
        //return "hello";
        $data = $teacher->find($id);
       return view('teacher.edit', compact('data'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Teacher $teacher,$id)
    {
         $teacher = $teacher->find($id);
        $data = [
            'name' => $request->name,
            'email' => $request->email,
            'phone' => $request->teacher,
            'subject' => $request->subject,
        ];
        $teacher->update($data);
        return redirect('/teacher');
    }
    

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Teacher $teacher,$id)
    {
        $teacher = Teacher::find($teacher);
        $teacher->delete();
        //dd($id);
       return redirect('/teacher');
    }
}
