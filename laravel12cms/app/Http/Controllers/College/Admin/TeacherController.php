<?php

namespace App\Http\Controllers\College\Admin;

use App\Models\Department;
use App\Models\Teacher;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Validation\Rule;

class TeacherController extends CrudController
{
    protected string $model = Teacher::class;
    protected string $title = 'Teachers';
    protected string $path = 'teachers';
    protected array $searchable = ['name', 'email', 'designation'];
    protected array $with = ['department:id,name'];

    protected function columns(): array
    {
        return [
            ['key' => 'name', 'label' => 'Name'], ['key' => 'designation', 'label' => 'Designation'],
            ['key' => 'department.name', 'label' => 'Department'], ['key' => 'email', 'label' => 'Email'],
            ['key' => 'is_active', 'label' => 'Active', 'type' => 'bool'],
        ];
    }

    protected function fields(): array
    {
        return [
            ['name' => 'name', 'label' => 'Full name', 'required' => true],
            ['name' => 'email', 'label' => 'Email', 'type' => 'email', 'required' => true],
            ['name' => 'phone', 'label' => 'Phone'],
            ['name' => 'department_id', 'label' => 'Department', 'type' => 'select', 'required' => true, 'options' => $this->options(Department::orderBy('name'))],
            ['name' => 'designation', 'label' => 'Designation', 'required' => true, 'default' => 'Lecturer'],
            ['name' => 'qualification', 'label' => 'Qualification'],
            ['name' => 'bio', 'label' => 'Short bio', 'type' => 'textarea'],
            ['name' => 'is_active', 'label' => 'Active?', 'type' => 'select', 'options' => $this->yesNo(), 'default' => 1],
        ];
    }

    protected function rules(?Model $record = null): array
    {
        return [
            'name' => ['required', 'string', 'max:120'],
            'email' => ['required', 'email', Rule::unique('teachers', 'email')->ignore($record?->id)],
            'phone' => ['nullable', 'string', 'max:30'],
            'department_id' => ['required', 'exists:departments,id'],
            'designation' => ['required', 'string', 'max:80'],
            'qualification' => ['nullable', 'string', 'max:150'],
            'bio' => ['nullable', 'string'],
            'is_active' => ['required', 'boolean'],
        ];
    }
}
