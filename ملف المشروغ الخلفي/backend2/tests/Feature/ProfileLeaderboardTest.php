<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\DB;
use Tests\TestCase;

class ProfileLeaderboardTest extends TestCase
{
    use RefreshDatabase;

    private int $uid;
    private string $token;

    protected function setUp(): void
    {
        parent::setUp();
        $this->uid = DB::table('app_users')->insertGetId([
            'name' => 'Profile Test', 'email' => 'p_' . time() . '@example.com',
            'password' => bcrypt('Secret123!'), 'created_at' => now(),
        ]);
        $plain = 'test_' . bin2hex(random_bytes(16));
        DB::table('app_user_tokens')->insert([
            'app_user_id' => $this->uid, 'token_hash' => hash('sha256', $plain),
            'expires_at' => now()->addHour(), 'created_at' => now(), 'updated_at' => now(),
        ]);
        $this->token = $plain;
    }

    public function test_profile_requires_auth(): void
    {
        $this->getJson('/api/v1/gamification/profile')->assertStatus(401);
    }

    public function test_profile_returns_structure(): void
    {
        $r = $this->withHeader('Authorization', 'Bearer ' . $this->token)
            ->getJson('/api/v1/gamification/profile');
        $r->assertStatus(200);
        $r->assertJsonStructure([
            'success', 'data' => [
                'user' => ['id', 'name', 'phone', 'member_since'],
                'stats' => [
                    'total_xp', 'total_coins',
                    'level' => ['number', 'title', 'current_threshold', 'next_threshold', 'progress_percentage', 'xp_to_next_level', 'is_max_level'],
                    'achievements' => ['earned', 'total'],
                    'tasks' => ['completed_total', 'total_available'],
                    'streak' => ['current', 'longest', 'last_active_date', 'active_today'],
                    'pillars' => ['quran', 'adhkar', 'dua', 'sharing'],
                ],
            ],
        ]);
        $r->assertJsonPath('data.stats.total_xp', 0);
        $r->assertJsonPath('data.stats.level.number', 1);
    }

    public function test_level_resolver_thresholds(): void
    {
        $lr = app(\App\Services\Gamification\LevelResolver::class);
        $this->assertSame(1, $lr->forXp(0)['number']);
        $this->assertSame(1, $lr->forXp(99)['number']);
        $this->assertSame(2, $lr->forXp(100)['number']);
        $this->assertSame(2, $lr->forXp(299)['number']);
        $this->assertSame(3, $lr->forXp(300)['number']);
        $this->assertSame(10, $lr->forXp(999999)['number']);
        $this->assertTrue($lr->forXp(999999)['is_max_level']);
    }

    public function test_leaderboard_requires_auth(): void
    {
        $this->getJson('/api/v1/gamification/leaderboard')->assertStatus(401);
    }

    public function test_leaderboard_returns_structure(): void
    {
        $r = $this->withHeader('Authorization', 'Bearer ' . $this->token)
            ->getJson('/api/v1/gamification/leaderboard?limit=10');
        $r->assertStatus(200);
        $r->assertJsonStructure([
            'success', 'data' => [
                'score_type', 'period',
                'top',
                'me' => ['rank', 'user_id', 'name', 'level', 'level_title', 'score', 'in_top'],
            ],
        ]);
        $r->assertJsonPath('data.score_type', 'xp');
    }

    public function test_me_endpoint_includes_xp_and_level(): void
    {
        $r = $this->withHeader('Authorization', 'Bearer ' . $this->token)
            ->getJson('/api/v1/auth/me');
        $r->assertStatus(200);
        $r->assertJsonStructure(['data' => ['user' => ['id', 'name', 'total_xp', 'total_coins', 'level', 'level_title']]]);
        $r->assertJsonPath('data.user.total_xp', 0);
        $r->assertJsonPath('data.user.level', 1);
    }
}
