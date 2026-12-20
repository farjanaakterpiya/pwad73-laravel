<?php

namespace App\Models\Concerns;

use Illuminate\Support\Str;

trait HasSlug
{
    // Column used to build the slug (override with $slugSource in the model).
    protected static function bootHasSlug(): void
    {
        static::saving(function ($model) {
            if (! empty($model->slug)) {
                return;
            }
            $source = $model->{$model->slugSource ?? 'name'};
            $base = Str::slug($source) ?: Str::random(6);
            $slug = $base;
            $i = 2;
            while (static::where('slug', $slug)->where('id', '!=', $model->id ?? 0)->exists()) {
                $slug = $base.'-'.$i++;
            }
            $model->slug = $slug;
        });
    }
}
