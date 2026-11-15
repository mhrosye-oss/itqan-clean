<?php

namespace Tests\Feature;

use Database\Seeders\GamificationAchievementSeeder;
use Database\Seeders\GamificationStageSeeder;
use Database\Seeders\GamificationTaskSeeder;
use Database\Seeders\GamificationWorldSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\DB;
use Tests\TestCase;

class ActivityTest extends TestCase
{
    use RefreshDatabase;

    private int $userId;
    private string $plainToken;

    protected function setUp(): void
    {
        parent::setUp();
        $this->seed(GamificationWorldSeeder::class);
        $this->seed(GamificationStageSeeder::class);
        $this->seed(GamificationTaskSeeder::class);
        $this->seed(GamificationAchievementSeeder::class);
        $this->userId = DB::table('app_users')->insertGetId([
            'name' => 'Activity Test',
            'email' => 'act_' . time() . '@example.com',
            'password' => bcrypt('Secret123!'),
            'created_at' => now(),
        ]);
        $this->plainToken = 'test_' . bin2hex(random_bytes(16));
        DB::table('app_user_tokens')->insert([
            'app_user_id' => $this->userId,
            'token_hash' => hash('sha256', $this->plainToken),
            'expires_at' => now()->addHour(),
            'created_at' => now(),
            'updated_at' => now(),
        ]);
    }

    public function test_activity_requires_authentication(): void
    {
        $response = $this->postJson('/api/v1/gamification/activities', [
            'activity_type' => 'quran.reading',
            'idempotency_key' => (string) \Illuminate\Support\Str::uuid(),
        ]);
        $response->assertStatus(401);
    }

    public function test_activity_creates_wallet_and_grants_xp(): void
    {
        $uuid = (string) \Illuminate\Support\Str::uuid();
        $response = $this->withHeader('Authorization', 'Bearer ' . $this->plainToken)
            ->postJson('/api/v1/gamification/activities', [
                'activity_type' => 'quran.reading',
                'idempotency_key' => $uuid,
                'metadata' => ['pages' => 3],
            ]);
        $response->assertStatus(201);
        $wallet = DB::table('gamification_xp_wallets')->where('app_user_id', $this->userId)->first();
        $this->assertNotNull($wallet);
        $this->assertGreaterThan(0, (int) $wallet->balance);
    }

    public function test_activity_is_idempotent(): void
    {
        $uuid = (string) \Illuminate\Support\Str::uuid();
        $payload = ['activity_type' => 'quran.reading', 'idempotency_key' => $uuid];
        $first = $this->withHeader('Authorization', 'Bearer ' . $this->plainToken)
            ->postJson('/api/v1/gamification/activities', $payload);
        $first->assertStatus(201);
        $second = $this->withHeader('Authorization', 'Bearer ' . $this->plainToken)
            ->postJson('/api/v1/gamification/activities', $payload);
        $second->assertStatus(200);
        $second->assertJsonPath('duplicate', true);
    }

    public function test_activity_invalid_type_returns_422(): void
    {
        $response = $this->withHeader('Authorization', 'Bearer ' . $this->plainToken)
            ->postJson('/api/v1/gamification/activities', [
                'activity_type' => 'bad_type',
                'idempotency_key' => (string) \Illuminate\Support\Str::uuid(),
            ]);
        $response->assertStatus(422);
    }

    public function test_activity_invalid_uuid_returns_422(): void
    {
        $response = $this->withHeader('Authorization', 'Bearer ' . $this->plainToken)
            ->postJson('/api/v1/gamification/activities', [
                'activity_type' => 'quran.reading',
                'idempotency_key' => 'not-a-uuid',
            ]);
        $response->assertStatus(422);
    }

    public function test_activity_creates_audit_records(): void
    {
        $uuid = (string) \Illuminate\Support\Str::uuid();
        $this->withHeader('Authorization', 'Bearer ' . $this->plainToken)
            ->postJson('/api/v1/gamification/activities', [
                'activity_type' => 'quran.reading',
                'idempotency_key' => $uuid,
            ])
            ->assertStatus(201);
        $auditsXp = DB::table('gamification_reward_audits')
            ->where('app_user_id', $this->userId)->where('reward_type', 'xp')->count();
        $this->assertGreaterThanOrEqual(1, $auditsXp);
    }
}
