<?php

namespace App\Http\Controllers\College\Admin;

use App\Models\Course;
use App\Models\Department;
use App\Models\Teacher;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Validation\Rule;

class CourseController extends CrudController
{
    protected string $model = Course::class;
    protected string $title = 'Courses';
    protected string $path = 'courses';
    protected array $searchable = ['code', 'title'];
    protected array $with = ['department:id,name', 'teacher:id,name'];

    protected function columns(): array
    {
        return [
            ['key' => 'code', 'label' => 'Code'], ['key' => 'title', 'label' => 'Title'],
            ['key' => 'department.name', 'label' => 'Department'], ['key' => 'teacher.name', 'label' => 'Teacher'],
            ['key' => 'credit', 'label' => 'Credit'], ['key' => 'semester', 'label' => 'Sem.'],
        ];
    }

    protected function fields(): array
    {
        return [
            ['name' => 'department_id', 'label' => 'Department', 'type' => 'select', 'required' => true, 'options' => $this->options(Department::orderBy('name'))],
            ['name' => 'teacher_id', 'label' => 'Assigned teacher', 'type' => 'select', 'options' => $this->options(Teacher::orderBy('name'))],
            ['name' => 'code', 'label' => 'Course code', 'required' => true],
            ['name' => 'title', 'label' => 'Course title', 'required' => true],
            ['name' => 'credit', 'label' => 'Credit hours', 'type' => 'number', 'required' => true, 'default' => 3],
            ['name' => 'semester', 'label' => 'Semester', 'type' => 'number', 'required' => true, 'default' => 1],
            ['name' => 'description', 'label' => 'Description', 'type' => 'textarea'],
            ['name' => 'is_active', 'label' => 'Active?', 'type' => 'select', 'options' => $this->yesNo(), 'default' => 1],
        ];
    }

    protected function rules(?Model $record = null): array
    {
        return [
            'department_id' => ['required', 'exists:departments,id'],
            'teacher_id' => ['nullable', 'exists:teachers,id'],
            'code' => ['required', 'string', 'max:20', Rule::unique('courses', 'code')->ignore($record?->id)],
            'title' => ['required', 'string', 'max:150'],
            'credit' => ['required', 'numeric', 'between:0.5,9'],
            'semester' => ['required', 'integer', 'between:1,12'],
            'description' => ['nullable', 'string'],
            'is_active' => ['required', 'boolean'],
        ];
    }
}
