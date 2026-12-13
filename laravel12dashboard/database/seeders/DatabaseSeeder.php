<?php

namespace Database\Seeders;
use App\Models\Category;
use App\Models\Product;                     
use App\Models\User;
use Illuminate\Support\Facades\Hash;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // User::factory(10)->create();

        // User::factory()->create([
        //     'name' => 'Test User',
        //     'email' => 'test@example.com',
        // ]);

        User::create([
            'name' => 'piya',
            'email' => 'piya@gmail.com',
            'password' => Hash::make('1p1p1p1p'),
        ]);
       Category::factory(20)->create();
       Product::factory(200)->create();
    }
}
