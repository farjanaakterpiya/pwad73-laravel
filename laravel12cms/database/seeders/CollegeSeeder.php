<?php

namespace Database\Seeders;

use App\Models\Attendance;
use App\Models\Course;
use App\Models\Department;
use App\Models\Event;
use App\Models\Fee;
use App\Models\Notice;
use App\Models\Result;
use App\Models\Student;
use App\Models\Teacher;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

/**
 * DEMO DATA ONLY. Demo logins (password: "password"):
 *   admin@college.test / teacher@college.test / student@college.test
 * Delete these accounts or change the passwords before going live.
 */
class CollegeSeeder extends Seeder
{
    private function user(string $name, string $email, string $role): User
    {
        $u = User::firstOrNew(['email' => $email]);
        $u->forceFill(['name' => $name, 'role' => $role, 'password' => Hash::make('password'), 'email_verified_at' => now()])->save();

        return $u;
    }

    public function run(): void
    {
        $this->user('College Admin', 'admin@college.test', 'admin');
        $tUser = $this->user('Dr. Rahim Uddin', 'teacher@college.test', 'teacher');
        $sUser = $this->user('Farhan Ahmed', 'student@college.test', 'student');

        $depts = collect([
            ['CSE', 'Computer Science & Engineering', '💻', 'Programming, databases, networking and software engineering for the digital age.'],
            ['BBA', 'Business Administration', '📈', 'Management, marketing, finance and entrepreneurship with real case studies.'],
            ['EEE', 'Electrical & Electronic Engineering', '⚡', 'Circuits, power systems, electronics and embedded technology.'],
            ['ENG', 'English', '📖', 'Language, literature and communication skills for global careers.'],
            ['PHY', 'Physics', '🔬', 'Classical and modern physics with hands-on laboratory work.'],
            ['MAT', 'Mathematics', '➗', 'Pure and applied mathematics, statistics and data analysis.'],
        ])->mapWithKeys(fn ($d) => [$d[0] => Department::updateOrCreate(['code' => $d[0]], ['name' => $d[1], 'icon' => $d[2], 'description' => $d[3], 'head_name' => 'Dr. '.$d[0].' Head', 'is_active' => 1])]);

        $teachers = collect([
            ['Dr. Rahim Uddin', 'teacher@college.test', 'CSE', 'Associate Professor', 'PhD in Computer Science', $tUser->id],
            ['Nusrat Jahan', 'nusrat@college.test', 'CSE', 'Lecturer', 'MSc in Software Engineering', null],
            ['Kamal Hossain', 'kamal@college.test', 'BBA', 'Assistant Professor', 'MBA, University of Dhaka', null],
            ['Sadia Rahman', 'sadia@college.test', 'EEE', 'Lecturer', 'MSc in Electrical Engineering', null],
            ['Imran Khan', 'imran@college.test', 'ENG', 'Senior Lecturer', 'MA in English Literature', null],
            ['Dr. Anwar Hossain', 'anwar@college.test', 'PHY', 'Professor', 'PhD in Physics', null],
        ])->map(fn ($t) => Teacher::updateOrCreate(['email' => $t[1]], ['name' => $t[0], 'department_id' => $depts[$t[2]]->id, 'designation' => $t[3], 'qualification' => $t[4], 'user_id' => $t[5], 'is_active' => 1]));

        $courseRows = [
            ['CSE101', 'Introduction to Programming', 'CSE', 3, 1, 0], ['CSE201', 'Data Structures', 'CSE', 3, 2, 0],
            ['CSE301', 'Database Management Systems', 'CSE', 3, 3, 1], ['CSE305', 'Web Engineering', 'CSE', 3, 3, 0],
            ['BBA101', 'Principles of Management', 'BBA', 3, 1, 2], ['BBA201', 'Marketing Fundamentals', 'BBA', 3, 2, 2],
            ['EEE101', 'Basic Electrical Circuits', 'EEE', 3, 1, 3], ['ENG101', 'English Composition', 'ENG', 3, 1, 4],
            ['PHY101', 'Mechanics & Waves', 'PHY', 3, 1, 5], ['MAT101', 'Calculus I', 'MAT', 3, 1, 5],
        ];
        $courses = collect($courseRows)->map(fn ($c) => Course::updateOrCreate(['code' => $c[0]], ['title' => $c[1], 'department_id' => $depts[$c[2]]->id, 'credit' => $c[3], 'semester' => $c[4], 'teacher_id' => $teachers[$c[5]]->id, 'description' => $c[1].' - course outline goes here.', 'is_active' => 1]));

        $names = ['Farhan Ahmed', 'Ayesha Siddika', 'Tanvir Hasan', 'Mim Akter', 'Rafiq Islam', 'Nadia Sultana', 'Sabbir Hossain', 'Tasnim Jahan', 'Arif Mahmud', 'Lamia Karim'];
        foreach ($names as $i => $n) {
            Student::updateOrCreate(['roll' => '2026'.str_pad($i + 1, 3, '0', STR_PAD_LEFT)], [
                'name' => $n, 'department_id' => $depts['CSE']->id, 'semester' => 3, 'session' => '2025-26', 'status' => 'active',
                'email' => strtolower(str_replace(' ', '.', $n)).'@student.test', 'gender' => $i % 2 ? 'female' : 'male',
                'user_id' => $i === 0 ? $sUser->id : null,
            ]);
        }
        $demo = Student::where('user_id', $sUser->id)->first();

        foreach ($courses->where('semester', 3) as $course) {
            foreach (Student::where('department_id', $course->department_id)->where('semester', 3)->get() as $s) {
                $marks = rand(48, 96);
                [$grade, $gpa] = Result::gradeFor($marks);
                Result::updateOrCreate(['student_id' => $s->id, 'course_id' => $course->id], ['semester' => 3, 'marks' => $marks, 'grade' => $grade, 'gpa' => $gpa]);
                foreach (range(1, 6) as $d) {
                    Attendance::updateOrCreate(['course_id' => $course->id, 'student_id' => $s->id, 'date' => now()->subDays($d * 2)->toDateString()], ['status' => rand(1, 10) > 2 ? 'present' : 'absent']);
                }
            }
        }

        if ($demo) {
            Fee::updateOrCreate(['student_id' => $demo->id, 'title' => 'Semester 3 Tuition'], ['amount' => 15000, 'paid' => 10000, 'status' => 'partial', 'due_date' => now()->addDays(20)]);
            Fee::updateOrCreate(['student_id' => $demo->id, 'title' => 'Exam Fee'], ['amount' => 2000, 'paid' => 2000, 'status' => 'paid', 'due_date' => now()->subDays(10)]);
        }

        foreach ([
            ['Admission Open for 2027 Session', 'Admission', 'Online applications are now open for all departments. Apply before the deadline.'],
            ['Mid-term Examination Schedule Published', 'Exam', "The mid-term examination routine is available.\nPlease collect your admit card from the office."],
            ['Winter Vacation Notice', 'Holiday', 'The college will remain closed for winter vacation as per the academic calendar.'],
            ['Semester 2 Results Published', 'Result', 'Results are now available in the student portal.'],
        ] as $k => $n) {
            Notice::updateOrCreate(['title' => $n[0]], ['category' => $n[1], 'body' => $n[2], 'published_at' => now()->subDays($k * 3)->toDateString(), 'is_published' => 1]);
        }

        foreach ([['Annual Sports Day', 'College Ground', 12], ['Science & Tech Fair', 'Main Auditorium', 25], ['Cultural Evening', 'Auditorium', 40]] as $e) {
            Event::updateOrCreate(['title' => $e[0]], ['location' => $e[1], 'description' => $e[0].' - details will be announced soon.', 'starts_at' => now()->addDays($e[2])->toDateString()]);
        }
    }
}
