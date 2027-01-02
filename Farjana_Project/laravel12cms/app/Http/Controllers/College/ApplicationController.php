<?php

namespace App\Http\Controllers\College;

use App\Http\Controllers\Controller;
use App\Models\Application;
use Illuminate\Http\Request;

class ApplicationController extends Controller
{
    public function store(Request $request)
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:120'],
            'email' => ['required', 'email', 'max:150'],
            'phone' => ['required', 'string', 'max:30'],
            'department_id' => ['required', 'exists:departments,id'],
            'previous_school' => ['nullable', 'string', 'max:150'],
            'gpa' => ['nullable', 'numeric', 'between:0,5'],
            'message' => ['nullable', 'string', 'max:2000'],
        ]);

        Application::create($data + ['status' => 'pending']);
        // TODO: Mail::to(config('mail.from.address'))->send(new NewApplication($application));

        return back()->with('success', 'Thank you! Your application has been received. We will contact you soon.');
    }
}
