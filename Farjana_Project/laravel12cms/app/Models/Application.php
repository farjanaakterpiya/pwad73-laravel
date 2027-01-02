<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Application extends Model
{
    protected $fillable = ['name', 'email', 'phone', 'department_id', 'previous_school', 'gpa', 'message', 'status'];

    public function department() { return $this->belongsTo(Department::class); }
}
