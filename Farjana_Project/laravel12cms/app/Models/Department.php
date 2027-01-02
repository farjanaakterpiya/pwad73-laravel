<?php

namespace App\Models;

use App\Models\Concerns\HasSlug;
use Illuminate\Database\Eloquent\Model;

class Department extends Model
{
    use HasSlug;

    protected $fillable = ['name', 'code', 'slug', 'head_name', 'icon', 'description', 'is_active'];

    public function courses() { return $this->hasMany(Course::class); }
    public function teachers() { return $this->hasMany(Teacher::class); }
    public function students() { return $this->hasMany(Student::class); }
}
