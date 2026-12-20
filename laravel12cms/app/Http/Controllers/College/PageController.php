<?php

namespace App\Http\Controllers\College;

use App\Http\Controllers\Controller;
use App\Models\Course;
use App\Models\Department;
use App\Models\Event;
use App\Models\Notice;
use App\Models\Student;
use App\Models\Teacher;
use Illuminate\Http\Request;
use Inertia\Inertia;

class PageController extends Controller
{
    public function home()
    {
        return Inertia::render('College/Public/Home', [
            'stats' => [
                'students' => Student::count(),
                'teachers' => Teacher::count(),
                'departments' => Department::count(),
                'courses' => Course::count(),
            ],
            'departments' => Department::where('is_active', 1)->withCount('courses')->orderBy('name')->take(6)->get(),
            'notices' => Notice::published()->latest('published_at')->take(4)->get(['id', 'title', 'slug', 'category', 'published_at']),
            'events' => Event::whereDate('starts_at', '>=', now()->toDateString())->orderBy('starts_at')->take(3)->get(),
        ]);
    }

    public function about() { return Inertia::render('College/Public/About'); }
    public function gallery() { return Inertia::render('College/Public/Gallery'); }
    public function contact() { return Inertia::render('College/Public/Contact'); }

    public function departments()
    {
        return Inertia::render('College/Public/Departments', [
            'departments' => Department::where('is_active', 1)->withCount(['courses', 'teachers'])->orderBy('name')->get(),
        ]);
    }

    public function department(string $slug)
    {
        $department = Department::where('slug', $slug)->where('is_active', 1)
            ->with([
                'courses' => fn ($q) => $q->where('is_active', 1)->orderBy('semester')->orderBy('code'),
                'teachers' => fn ($q) => $q->where('is_active', 1)->orderBy('name'),
            ])->firstOrFail();

        return Inertia::render('College/Public/DepartmentShow', ['department' => $department]);
    }

    public function courses(Request $request)
    {
        $courses = Course::with('department:id,name')->where('is_active', 1)
            ->when($request->integer('department'), fn ($q, $id) => $q->where('department_id', $id))
            ->orderBy('code')->paginate(12)->withQueryString();

        return Inertia::render('College/Public/Courses', [
            'courses' => $courses,
            'departments' => Department::where('is_active', 1)->orderBy('name')->get(['id', 'name']),
            'filters' => ['department' => $request->input('department')],
        ]);
    }

    public function faculty()
    {
        return Inertia::render('College/Public/Faculty', [
            'teachers' => Teacher::with('department:id,name')->where('is_active', 1)->orderBy('name')->get(),
        ]);
    }

    public function admissions()
    {
        return Inertia::render('College/Public/Admissions', [
            'departments' => Department::where('is_active', 1)->orderBy('name')->get(['id', 'name']),
        ]);
    }

    public function notices()
    {
        return Inertia::render('College/Public/Notices', [
            'notices' => Notice::published()->latest('published_at')->paginate(10),
        ]);
    }

    public function notice(string $slug)
    {
        return Inertia::render('College/Public/NoticeShow', ['notice' => Notice::published()->where('slug', $slug)->firstOrFail()]);
    }

    public function events()
    {
        return Inertia::render('College/Public/Events', ['events' => Event::orderByDesc('starts_at')->take(30)->get()]);
    }
}
