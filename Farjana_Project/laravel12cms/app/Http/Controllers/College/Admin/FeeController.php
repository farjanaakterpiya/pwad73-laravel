<?php

namespace App\Http\Controllers\College\Admin;

use App\Models\Fee;
use App\Models\Student;
use Illuminate\Database\Eloquent\Model;

class FeeController extends CrudController
{
    protected string $model = Fee::class;
    protected string $title = 'Fees';
    protected string $path = 'fees';
    protected array $searchable = ['title'];
    protected array $with = ['student:id,roll,name'];

    protected function columns(): array
    {
        return [
            ['key' => 'student.roll', 'label' => 'Roll'], ['key' => 'student.name', 'label' => 'Student'],
            ['key' => 'title', 'label' => 'Fee'], ['key' => 'amount', 'label' => 'Amount'], ['key' => 'paid', 'label' => 'Paid'],
            ['key' => 'due_date', 'label' => 'Due', 'type' => 'date'], ['key' => 'status', 'label' => 'Status', 'badge' => true],
        ];
    }

    protected function fields(): array
    {
        $students = Student::orderBy('roll')->limit(500)->get()->map(fn ($s) => ['value' => $s->id, 'label' => "{$s->roll} — {$s->name}"])->all();

        return [
            ['name' => 'student_id', 'label' => 'Student', 'type' => 'select', 'required' => true, 'options' => $students],
            ['name' => 'title', 'label' => 'Fee title', 'required' => true, 'default' => 'Semester Tuition Fee'],
            ['name' => 'amount', 'label' => 'Amount (৳)', 'type' => 'number', 'required' => true],
            ['name' => 'paid', 'label' => 'Paid so far (৳)', 'type' => 'number', 'default' => 0],
            ['name' => 'due_date', 'label' => 'Due date', 'type' => 'date'],
        ];
    }

    protected function rules(?Model $record = null): array
    {
        return [
            'student_id' => ['required', 'exists:students,id'],
            'title' => ['required', 'string', 'max:120'],
            'amount' => ['required', 'numeric', 'min:0'],
            'paid' => ['nullable', 'numeric', 'min:0', 'lte:amount'],
            'due_date' => ['nullable', 'date'],
        ];
    }

    protected function prepare(array $data, ?Model $record = null): array
    {
        $data['paid'] = (float) ($data['paid'] ?? 0);
        $data['status'] = $data['paid'] >= (float) $data['amount'] ? 'paid' : ($data['paid'] > 0 ? 'partial' : 'unpaid');

        return $data;
    }
}
