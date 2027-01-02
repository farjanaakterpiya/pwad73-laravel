<?php

namespace App\Http\Controllers\College\Student;

use App\Http\Controllers\Controller;
use App\Models\Attendance;
use App\Models\Fee;
use App\Models\Notice;
use App\Models\Result;
use App\Models\Student;
use Illuminate\Http\Request;
use Inertia\Inertia;

class PortalController extends Controller
{
    private function student(Request $request): ?Student
    {
        return Student::with('department:id,name')->where('user_id', $request->user()->id)->first();
    }

    /** Credit-weighted GPA for a collection of results (with course loaded). */
    private function gpa($results): ?float
    {
        $credits = $results->sum(fn ($r) => (float) $r->course->credit);

        return $credits > 0 ? round($results->sum(fn ($r) => (float) $r->gpa * (float) $r->course->credit) / $credits, 2) : null;
    }

    public function dashboard(Request $request)
    {
        $student = $this->student($request);
        $results = $student ? Result::with('course:id,credit')->where('student_id', $student->id)->get() : collect();
        $att = $student ? Attendance::where('student_id', $student->id) : null;
        $total = $att?->count() ?? 0;
        $present = $student ? Attendance::where('student_id', $student->id)->whereIn('status', ['present', 'late'])->count() : 0;
        $dues = $student ? Fee::where('student_id', $student->id)->get()->sum(fn ($f) => $f->amount - $f->paid) : 0;

        return Inertia::render('College/Student/Dashboard', [
            'student' => $student,
            'cgpa' => $this->gpa($results),
            'attendanceRate' => $total ? round($present / $total * 100) : null,
            'dues' => round($dues, 2),
            'notices' => Notice::published()->latest('published_at')->take(5)->get(['id', 'title', 'slug', 'published_at']),
        ]);
    }

    public function results(Request $request)
    {
        $student = $this->student($request);
        $results = $student ? Result::with('course:id,code,title,credit')->where('student_id', $student->id)->orderBy('semester')->get() : collect();

        $semesters = $results->groupBy('semester')->map(fn ($rows, $sem) => [
            'semester' => $sem, 'gpa' => $this->gpa($rows), 'rows' => $rows->values(),
        ])->values();

        return Inertia::render('College/Student/Results', ['cgpa' => $this->gpa($results), 'semesters' => $semesters]);
    }

    public function attendance(Request $request)
    {
        $student = $this->student($request);
        $records = $student ? Attendance::with('course:id,code,title')->where('student_id', $student->id)->latest('date')->get() : collect();

        $summary = $records->groupBy('course_id')->map(function ($rows) {
            $present = $rows->whereIn('status', ['present', 'late'])->count();

            return [
                'code' => $rows->first()->course->code, 'title' => $rows->first()->course->title,
                'present' => $present, 'total' => $rows->count(), 'rate' => (int) round($present / max(1, $rows->count()) * 100),
            ];
        })->values();

        return Inertia::render('College/Student/Attendance', ['summary' => $summary, 'recent' => $records->take(15)->values()]);
    }

    public function fees(Request $request)
    {
        $student = $this->student($request);
        $fees = $student ? Fee::where('student_id', $student->id)->orderBy('due_date')->get() : collect();

        return Inertia::render('College/Student/Fees', [
            'fees' => $fees,
            'totalDue' => round($fees->sum(fn ($f) => $f->amount - $f->paid), 2),
        ]);
    }
}
