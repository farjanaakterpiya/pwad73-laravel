<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Result extends Model
{
    protected $fillable = ['student_id', 'course_id', 'semester', 'marks', 'grade', 'gpa'];

    public function student() { return $this->belongsTo(Student::class); }
    public function course() { return $this->belongsTo(Course::class); }

    /** Bangladesh-style 4.00 grading scale. Edit to match your institution. @return array{0:string,1:float} */
    public static function gradeFor(float $marks): array
    {
        return match (true) {
            $marks >= 80 => ['A+', 4.00],
            $marks >= 75 => ['A', 3.75],
            $marks >= 70 => ['A-', 3.50],
            $marks >= 65 => ['B+', 3.25],
            $marks >= 60 => ['B', 3.00],
            $marks >= 55 => ['B-', 2.75],
            $marks >= 50 => ['C+', 2.50],
            $marks >= 45 => ['C', 2.25],
            $marks >= 40 => ['D', 2.00],
            default => ['F', 0.00],
        };
    }
}
