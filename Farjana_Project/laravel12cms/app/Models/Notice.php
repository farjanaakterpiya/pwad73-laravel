<?php

namespace App\Models;

use App\Models\Concerns\HasSlug;
use Illuminate\Database\Eloquent\Model;

class Notice extends Model
{
    use HasSlug;

    protected $slugSource = 'title';
    protected $fillable = ['title', 'slug', 'category', 'body', 'published_at', 'is_published'];
    protected $casts = ['published_at' => 'date:Y-m-d'];

    public function scopePublished($q)
    {
        return $q->where('is_published', 1)->whereDate('published_at', '<=', now()->toDateString());
    }
}
