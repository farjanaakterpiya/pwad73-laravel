<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
   protected $fillable = [
    'name',
    'description',
    'price',
    'quantity',
    'featured_photo',
    'category',
   ];
//    protected $table = 'myproducts';
}
