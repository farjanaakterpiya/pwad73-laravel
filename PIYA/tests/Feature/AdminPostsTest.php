<?php

namespace Tests\Feature;

use App\Models\Post;
use App\Models\User;
use Database\Seeders\PermissionSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AdminPostsTest extends TestCase
{
    use RefreshDatabase;

    public function test_admin_can_see_posts_navigation_and_create_a_post(): void
    {
        $this->seed(PermissionSeeder::class);
        $admin = User::factory()->create();
        $admin->assignRole('admin');

        $this->actingAs($admin)
            ->get(route('admin.posts.index'))
            ->assertOk()
            ->assertSee(route('admin.posts.index'));

        $this->actingAs($admin)
            ->post(route('admin.posts.store'), [
                'title' => 'Shipping update',
                'description' => 'New delivery information',
            ])
            ->assertRedirect();

        $this->assertDatabaseHas('posts', [
            'title' => 'Shipping update',
            'description' => 'New delivery information',
        ]);
        $this->assertSame('Shipping update', Post::firstOrFail()->title);
    }
}
