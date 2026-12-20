<?php

namespace App\Http\Controllers\College\Teacher;

use App\Http\Controllers\Controller;
use App\Models\Attendance;
use App\Models\Course;
use App\Models\Result;
use App\Models\Student;
use App\Models\Teacher;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Inertia\Inertia;

/**
 * Attendance + marks entry. A course's roster = active students of the course's department
 * and semester. Swap roster() for an enrollments table if you need per-student registration.
 */
class RosterController extends Controller
{
    private function courses(Request $request)
    {
        $q = Course::query()->orderBy('code');
        if ($request->user()->role !== 'admin') {
            $q->where('teacher_id', Teacher::where('user_id', $request->user()->id)->value('id') ?? 0);
        }

        return $q->get(['id', 'code', 'title', 'department_id', 'semester']);
    }

    private function roster(Course $course)
    {
        return Student::where('department_id', $course->department_id)->where('semester', $course->semester)
            ->where('status', 'active')->orderBy('roll')->get(['id', 'roll', 'name']);
    }

    private function selected(Request $request, $courses, ?int $id): ?Course
    {
        return $id ? $courses->firstWhere('id', $id) : null;
    }

    // ---- Attendance ----
    public function attendance(Request $request)
    {
        $courses = $this->courses($request);
        $course = $this->selected($request, $courses, $request->integer('course_id') ?: null);
        $date = $request->input('date', now()->toDateString());
        $students = [];

        if ($course) {
            $existing = Attendance::where('course_id', $course->id)->whereDate('date', $date)->pluck('status', 'student_id');
            $students = $this->roster($course)->map(fn ($s) => ['id' => $s->id, 'roll' => $s->roll, 'name' => $s->name, 'value' => $existing[$s->id] ?? 'present']);
        }

        return Inertia::render('College/Teacher/Roster', compact('courses', 'course', 'date', 'students') + ['mode' => 'attendance']);
    }

    public function saveAttendance(Request $request)
    {
        $request->validate(['course_id' => ['required', 'integer'], 'date' => ['required', 'date'], 'entries' => ['required', 'array']]);
        $course = $this->selected($request, $this->courses($request), (int) $request->course_id);
        abort_unless($course, 403, 'This course is not assigned to you.');

        foreach ($this->roster($course) as $student) {
            $status = $request->input("entries.{$student->id}", 'present');
            $status = in_array($status, ['present', 'absent', 'late'], true) ? $status : 'present';
            Attendance::updateOrCreate(
                ['course_id' => $course->id, 'student_id' => $student->id, 'date' => $request->date],
                ['status' => $status]
            );
        }

        return back()->with('success', 'Attendance saved.');
    }

    // ---- Marks ----
    public function marks(Request $request)
    {
        $courses = $this->courses($request);
        $course = $this->selected($request, $courses, $request->integer('course_id') ?: null);
        $students = [];

        if ($course) {
            $existing = Result::where('course_id', $course->id)->pluck('marks', 'student_id');
            $students = $this->roster($course)->map(fn ($s) => ['id' => $s->id, 'roll' => $s->roll, 'name' => $s->name, 'value' => $existing[$s->id] ?? '']);
        }

        return Inertia::render('College/Teacher/Roster', compact('courses', 'course', 'students') + ['mode' => 'marks', 'date' => now()->toDateString()]);
    }

    public function saveMarks(Request $request)
    {
        $request->validate(['course_id' => ['required', 'integer'], 'entries' => ['required', 'array']]);
        $course = $this->selected($request, $this->courses($request), (int) $request->course_id);
        abort_unless($course, 403, 'This course is not assigned to you.');

        foreach ($this->roster($course) as $student) {
            $raw = $request->input("entries.{$student->id}");
            if ($raw === null || $raw === '' || ! is_numeric($raw)) {
                continue;
            }
            $marks = max(0, min(100, (float) $raw));
            [$grade, $gpa] = Result::gradeFor($marks);
            Result::updateOrCreate(
                ['student_id' => $student->id, 'course_id' => $course->id],
                ['semester' => $course->semester, 'marks' => $marks, 'grade' => $grade, 'gpa' => $gpa]
            );
        }

        return back()->with('success', 'Marks saved and grades calculated.');
    }
}
