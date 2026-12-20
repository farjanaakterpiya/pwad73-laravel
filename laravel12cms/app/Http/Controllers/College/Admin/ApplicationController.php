<?php

namespace App\Http\Controllers\College\Admin;

use App\Models\Application;
use App\Models\Department;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Validation\Rule;

class ApplicationController extends CrudController
{
    protected string $model = Application::class;
    protected string $title = 'Applications';
    protected string $path = 'applications';
    protected array $searchable = ['name', 'email', 'phone'];
    protected array $with = ['department:id,name'];
    protected bool $canCreate = false; // applications come from the public admission form

    protected function columns(): array
    {
        return [
            ['key' => 'name', 'label' => 'Applicant'], ['key' => 'email', 'label' => 'Email'], ['key' => 'phone', 'label' => 'Phone'],
            ['key' => 'department.name', 'label' => 'Department'], ['key' => 'gpa', 'label' => 'GPA'],
            ['key' => 'created_at', 'label' => 'Applied', 'type' => 'date'], ['key' => 'status', 'label' => 'Status', 'badge' => true],
        ];
    }

    protected function fields(): array
    {
        return [
            ['name' => 'name', 'label' => 'Name', 'required' => true],
            ['name' => 'email', 'label' => 'Email', 'type' => 'email', 'required' => true],
            ['name' => 'phone', 'label' => 'Phone', 'required' => true],
            ['name' => 'department_id', 'label' => 'Department', 'type' => 'select', 'required' => true, 'options' => $this->options(Department::orderBy('name'))],
            ['name' => 'previous_school', 'label' => 'Previous school'],
            ['name' => 'gpa', 'label' => 'GPA', 'type' => 'number'],
            ['name' => 'message', 'label' => 'Message', 'type' => 'textarea'],
            ['name' => 'status', 'label' => 'Status', 'type' => 'select', 'required' => true, 'options' => [['value' => 'pending', 'label' => 'Pending'], ['value' => 'approved', 'label' => 'Approved'], ['value' => 'rejected', 'label' => 'Rejected']]],
        ];
    }

    protected function rules(?Model $record = null): array
    {
        return [
            'name' => ['required', 'string', 'max:120'],
            'email' => ['required', 'email'],
            'phone' => ['required', 'string', 'max:30'],
            'department_id' => ['required', 'exists:departments,id'],
            'previous_school' => ['nullable', 'string', 'max:150'],
            'gpa' => ['nullable', 'numeric', 'between:0,5'],
            'message' => ['nullable', 'string'],
            'status' => ['required', Rule::in(['pending', 'approved', 'rejected'])],
        ];
    }
}
