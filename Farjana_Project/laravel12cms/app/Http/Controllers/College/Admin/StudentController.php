<?php

namespace App\Http\Controllers\College\Admin;

use App\Models\Department;
use App\Models\Student;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Validation\Rule;

class StudentController extends CrudController
{
    protected string $model = Student::class;
    protected string $title = 'Students';
    protected string $path = 'students';
    protected array $searchable = ['name', 'roll', 'email', 'phone'];
    protected array $with = ['department:id,name'];

    protected function columns(): array
    {
        return [
            ['key' => 'roll', 'label' => 'Roll'], ['key' => 'name', 'label' => 'Name'],
            ['key' => 'department.name', 'label' => 'Department'], ['key' => 'semester', 'label' => 'Sem.'],
            ['key' => 'session', 'label' => 'Session'], ['key' => 'status', 'label' => 'Status', 'badge' => true],
        ];
    }

    protected function fields(): array
    {
        return [
            ['name' => 'roll', 'label' => 'Roll / Student ID', 'required' => true],
            ['name' => 'name', 'label' => 'Full name', 'required' => true],
            ['name' => 'department_id', 'label' => 'Department', 'type' => 'select', 'required' => true, 'options' => $this->options(Department::orderBy('name'))],
            ['name' => 'semester', 'label' => 'Semester', 'type' => 'number', 'required' => true, 'default' => 1],
            ['name' => 'session', 'label' => 'Session (e.g. 2026-27)'],
            ['name' => 'email', 'label' => 'Email', 'type' => 'email'],
            ['name' => 'phone', 'label' => 'Phone'],
            ['name' => 'gender', 'label' => 'Gender', 'type' => 'select', 'options' => [['value' => 'male', 'label' => 'Male'], ['value' => 'female', 'label' => 'Female'], ['value' => 'other', 'label' => 'Other']]],
            ['name' => 'dob', 'label' => 'Date of birth', 'type' => 'date'],
            ['name' => 'status', 'label' => 'Status', 'type' => 'select', 'required' => true, 'default' => 'active', 'options' => [['value' => 'active', 'label' => 'Active'], ['value' => 'graduated', 'label' => 'Graduated'], ['value' => 'suspended', 'label' => 'Suspended']]],
            ['name' => 'address', 'label' => 'Address', 'type' => 'textarea'],
        ];
    }

    protected function rules(?Model $record = null): array
    {
        return [
            'roll' => ['required', 'string', 'max:30', Rule::unique('students', 'roll')->ignore($record?->id)],
            'name' => ['required', 'string', 'max:120'],
            'department_id' => ['required', 'exists:departments,id'],
            'semester' => ['required', 'integer', 'between:1,12'],
            'session' => ['nullable', 'string', 'max:20'],
            'email' => ['nullable', 'email'],
            'phone' => ['nullable', 'string', 'max:30'],
            'gender' => ['nullable', Rule::in(['male', 'female', 'other'])],
            'dob' => ['nullable', 'date'],
            'status' => ['required', Rule::in(['active', 'graduated', 'suspended'])],
            'address' => ['nullable', 'string', 'max:255'],
        ];
    }
}
