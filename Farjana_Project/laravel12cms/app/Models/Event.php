<?php

namespace App\Models;

use App\Models\Concerns\HasSlug;
use Illuminate\Database\Eloquent\Model;

class Event extends Model
{
    use HasSlug;

    protected $slugSource = 'title';
    protected $fillable = ['title', 'slug', 'location', 'description', 'starts_at', 'ends_at'];
    protected $casts = ['starts_at' => 'date:Y-m-d', 'ends_at' => 'date:Y-m-d'];
}
