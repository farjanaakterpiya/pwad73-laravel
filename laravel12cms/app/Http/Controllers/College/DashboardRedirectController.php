<?php

namespace App\Http\Controllers\College;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

class DashboardRedirectController extends Controller
{
    /** Sends each logged-in user to the panel that matches their role. */
    public function __invoke(Request $request)
    {
        return match ($request->user()->role) {
            'admin' => redirect('/admin'),
            'teacher' => redirect('/teacher'),
            default => redirect('/student'),
        };
    }
}
