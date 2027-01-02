<?php

namespace App\Models;

use App\Models\Concerns\HasSlug;
use Illuminate\Database\Eloquent\Model;

class Course extends Model
{
    use HasSlug;

    protected $slugSource = 'title';
    protected $fillable = ['department_id', 'teacher_id', 'code', 'title', 'slug', 'credit', 'semester', 'description', 'is_active'];

    public function department() { return $this->belongsTo(Department::class); }
    public function teacher() { return $this->belongsTo(Teacher::class); }
    public function attendances() { return $this->hasMany(Attendance::class); }
    public function results() { return $this->hasMany(Result::class); }
}
