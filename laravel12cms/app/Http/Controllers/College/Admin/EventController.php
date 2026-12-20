<?php

namespace App\Http\Controllers\College\Admin;

use App\Models\Event;
use Illuminate\Database\Eloquent\Model;

class EventController extends CrudController
{
    protected string $model = Event::class;
    protected string $title = 'Events';
    protected string $path = 'events';
    protected array $searchable = ['title', 'location'];

    protected function columns(): array
    {
        return [
            ['key' => 'title', 'label' => 'Event'], ['key' => 'location', 'label' => 'Location'],
            ['key' => 'starts_at', 'label' => 'Starts', 'type' => 'date'], ['key' => 'ends_at', 'label' => 'Ends', 'type' => 'date'],
        ];
    }

    protected function fields(): array
    {
        return [
            ['name' => 'title', 'label' => 'Event title', 'required' => true, 'full' => true],
            ['name' => 'location', 'label' => 'Location'],
            ['name' => 'starts_at', 'label' => 'Start date', 'type' => 'date', 'required' => true],
            ['name' => 'ends_at', 'label' => 'End date', 'type' => 'date'],
            ['name' => 'description', 'label' => 'Description', 'type' => 'textarea'],
        ];
    }

    protected function rules(?Model $record = null): array
    {
        return [
            'title' => ['required', 'string', 'max:180'],
            'location' => ['nullable', 'string', 'max:150'],
            'starts_at' => ['required', 'date'],
            'ends_at' => ['nullable', 'date', 'after_or_equal:starts_at'],
            'description' => ['nullable', 'string'],
        ];
    }
}
