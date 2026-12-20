<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Teacher extends Model
{
    protected $fillable = ['user_id', 'department_id', 'name', 'email', 'phone', 'designation', 'qualification', 'bio', 'is_active'];

    public function user() { return $this->belongsTo(User::class); }
    public function department() { return $this->belongsTo(Department::class); }
    public function courses() { return $this->hasMany(Course::class); }
}
