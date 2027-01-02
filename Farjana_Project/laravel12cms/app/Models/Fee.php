<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Fee extends Model
{
    protected $fillable = ['student_id', 'title', 'amount', 'paid', 'due_date', 'status'];
    protected $casts = ['due_date' => 'date:Y-m-d'];

    public function student() { return $this->belongsTo(Student::class); }
}
