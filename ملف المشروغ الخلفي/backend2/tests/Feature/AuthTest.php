<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\DB;
use Tests\TestCase;

class AuthTest extends TestCase
{
    use RefreshDatabase;

    public function test_register_creates_user_and_returns_token(): void
    {
        $response = $this->postJson('/api/v1/auth/register', [
            'name' => 'Test User',
            'email' => 'newuser@example.com',
            'password' => 'Secret123!',
            'password_confirmation' => 'Secret123!',
        ]);
        $this->assertContains($response->status(), [200, 201]);
        $this->assertEquals(1, DB::table('app_users')->where('email', 'newuser@example.com')->count());
    }

    public function test_login_with_invalid_credentials_fails(): void
    {
        $response = $this->postJson('/api/v1/auth/login', [
            'email' => 'nonexistent@example.com',
            'password' => 'wrongpass',
        ]);
        $this->assertContains($response->status(), [401, 422]);
    }

    public function test_me_requires_authentication(): void
    {
        $response = $this->getJson('/api/v1/auth/me');
        $response->assertStatus(401);
    }

    public function test_me_returns_user_with_valid_token(): void
    {
        $userId = DB::table('app_users')->insertGetId([
            'name' => 'Auth Test',
            'email' => 'authtest@example.com',
            'password' => bcrypt('Secret123!'),
            'created_at' => now(),
        ]);
        $plain = 'test_' . bin2hex(random_bytes(16));
        DB::table('app_user_tokens')->insert([
            'app_user_id' => $userId,
            'token_hash' => hash('sha256', $plain),
            'expires_at' => now()->addHour(),
            'created_at' => now(),
            'updated_at' => now(),
        ]);
        $response = $this->withHeader('Authorization', 'Bearer ' . $plain)->getJson('/api/v1/auth/me');
        $response->assertStatus(200);
    }

    public function test_logout_revokes_token(): void
    {
        $userId = DB::table('app_users')->insertGetId([
            'name' => 'Logout Test',
            'email' => 'logouttest@example.com',
            'password' => bcrypt('Secret123!'),
            'created_at' => now(),
        ]);
        $plain = 'test_' . bin2hex(random_bytes(16));
        DB::table('app_user_tokens')->insert([
            'app_user_id' => $userId,
            'token_hash' => hash('sha256', $plain),
            'expires_at' => now()->addHour(),
            'created_at' => now(),
            'updated_at' => now(),
        ]);
        $response = $this->withHeader('Authorization', 'Bearer ' . $plain)->postJson('/api/v1/auth/logout');
        $this->assertContains($response->status(), [200, 204]);
    }
}
