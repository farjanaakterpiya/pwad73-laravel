<?php

namespace App\Http\Controllers\College\Admin;

use App\Models\Department;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Validation\Rule;

class DepartmentController extends CrudController
{
    protected string $model = Department::class;
    protected string $title = 'Departments';
    protected string $path = 'departments';
    protected array $searchable = ['name', 'code', 'head_name'];

    protected function columns(): array
    {
        return [
            ['key' => 'code', 'label' => 'Code'], ['key' => 'name', 'label' => 'Name'],
            ['key' => 'head_name', 'label' => 'Head'], ['key' => 'is_active', 'label' => 'Active', 'type' => 'bool'],
        ];
    }

    protected function fields(): array
    {
        return [
            ['name' => 'name', 'label' => 'Department name', 'required' => true],
            ['name' => 'code', 'label' => 'Code (e.g. CSE)', 'required' => true],
            ['name' => 'head_name', 'label' => 'Head of department'],
            ['name' => 'icon', 'label' => 'Icon (emoji)', 'default' => '🏛️'],
            ['name' => 'description', 'label' => 'Description', 'type' => 'textarea'],
            ['name' => 'is_active', 'label' => 'Active?', 'type' => 'select', 'options' => $this->yesNo(), 'default' => 1],
        ];
    }

    protected function rules(?Model $record = null): array
    {
        return [
            'name' => ['required', 'string', 'max:120'],
            'code' => ['required', 'string', 'max:12', Rule::unique('departments', 'code')->ignore($record?->id)],
            'head_name' => ['nullable', 'string', 'max:120'],
            'icon' => ['nullable', 'string', 'max:8'],
            'description' => ['nullable', 'string'],
            'is_active' => ['required', 'boolean'],
        ];
    }
}
