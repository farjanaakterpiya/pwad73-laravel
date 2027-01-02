<?php

namespace App\Http\Controllers\College\Admin;

use App\Models\Notice;
use Illuminate\Database\Eloquent\Model;

class NoticeController extends CrudController
{
    protected string $model = Notice::class;
    protected string $title = 'Notices';
    protected string $path = 'notices';
    protected array $searchable = ['title', 'category'];

    protected function columns(): array
    {
        return [
            ['key' => 'title', 'label' => 'Title'], ['key' => 'category', 'label' => 'Category'],
            ['key' => 'published_at', 'label' => 'Published', 'type' => 'date'], ['key' => 'is_published', 'label' => 'Live', 'type' => 'bool'],
        ];
    }

    protected function fields(): array
    {
        $cats = collect(['General', 'Exam', 'Admission', 'Event', 'Holiday', 'Result'])->map(fn ($c) => ['value' => $c, 'label' => $c])->all();

        return [
            ['name' => 'title', 'label' => 'Title', 'required' => true, 'full' => true],
            ['name' => 'category', 'label' => 'Category', 'type' => 'select', 'required' => true, 'options' => $cats, 'default' => 'General'],
            ['name' => 'published_at', 'label' => 'Publish date', 'type' => 'date', 'required' => true, 'default' => now()->toDateString()],
            ['name' => 'body', 'label' => 'Notice text', 'type' => 'textarea', 'required' => true],
            ['name' => 'is_published', 'label' => 'Published?', 'type' => 'select', 'options' => $this->yesNo(), 'default' => 1],
        ];
    }

    protected function rules(?Model $record = null): array
    {
        return [
            'title' => ['required', 'string', 'max:180'],
            'category' => ['required', 'string', 'max:40'],
            'published_at' => ['required', 'date'],
            'body' => ['required', 'string'],
            'is_published' => ['required', 'boolean'],
        ];
    }
}
