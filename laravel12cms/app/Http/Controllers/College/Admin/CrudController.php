<?php

namespace App\Http\Controllers\College\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Http\Request;
use Inertia\Inertia;

/**
 * Base class for every admin module. A subclass only describes its model, table columns,
 * form fields and validation rules; the React page `College/Admin/Resource` does the rest.
 */
abstract class CrudController extends Controller
{
    /** @var class-string<Model> */
    protected string $model;
    protected string $title;
    protected string $path;            // URL segment under /admin
    protected array $searchable = [];
    protected array $with = [];
    protected bool $canCreate = true;
    protected bool $canDelete = true;

    abstract protected function columns(): array;
    abstract protected function fields(): array;
    abstract protected function rules(?Model $record = null): array;

    /** Hook to adjust validated data before saving (computed fields, defaults...). */
    protected function prepare(array $data, ?Model $record = null): array
    {
        return $data;
    }

    public function index(Request $request)
    {
        $query = ($this->model)::query()->with($this->with);

        if (($term = trim((string) $request->input('search'))) !== '' && $this->searchable) {
            $query->where(function ($w) use ($term) {
                foreach ($this->searchable as $col) {
                    $w->orWhere($col, 'like', "%{$term}%");
                }
            });
        }

        return Inertia::render('College/Admin/Resource', [
            'title' => $this->title,
            'baseUrl' => '/admin/'.$this->path,
            'columns' => $this->columns(),
            'fields' => $this->fields(),
            'rows' => $query->latest('id')->paginate(10)->withQueryString(),
            'filters' => ['search' => $request->input('search')],
            'canCreate' => $this->canCreate,
            'canDelete' => $this->canDelete,
        ]);
    }

    public function store(Request $request)
    {
        abort_unless($this->canCreate, 404);
        ($this->model)::create($this->prepare($request->validate($this->rules())));

        return back()->with('success', 'Record created successfully.');
    }

    public function update(Request $request, int $id)
    {
        $record = ($this->model)::findOrFail($id);
        $record->update($this->prepare($request->validate($this->rules($record)), $record));

        return back()->with('success', 'Record updated successfully.');
    }

    public function destroy(int $id)
    {
        abort_unless($this->canDelete, 404);
        ($this->model)::findOrFail($id)->delete();

        return back()->with('success', 'Record deleted.');
    }

    /** Helper: [{value,label}] options for select fields. */
    protected function options($query, string $label = 'name', string $value = 'id'): array
    {
        return $query->get()->map(fn ($m) => ['value' => $m->{$value}, 'label' => (string) $m->{$label}])->all();
    }

    protected function yesNo(): array
    {
        return [['value' => 1, 'label' => 'Yes'], ['value' => 0, 'label' => 'No']];
    }
}
