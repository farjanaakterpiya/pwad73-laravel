<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Student extends Model
{
    protected $fillable = ['user_id', 'department_id', 'roll', 'name', 'email', 'phone', 'semester', 'session', 'gender', 'dob', 'address', 'status'];
    protected $casts = ['dob' => 'date:Y-m-d'];

    public function user() { return $this->belongsTo(User::class); }
    public function department() { return $this->belongsTo(Department::class); }
    public function attendances() { return $this->hasMany(Attendance::class); }
    public function results() { return $this->hasMany(Result::class); }
    public function fees() { return $this->hasMany(Fee::class); }
}
