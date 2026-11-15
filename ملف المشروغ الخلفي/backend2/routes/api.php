<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AppAuthController;
use App\Http\Controllers\Api\KhatmahApiController;
use App\Http\Controllers\Api\HifzApiController;
use App\Http\Controllers\Api\WaqfApiController;
use App\Http\Controllers\Api\ContributorApiController;

Route::prefix('v1')->group(function () {

    Route::get('/health', function () {
        return response()->json([
            'success' => true,
            'service' => 'Itqan API',
            'version' => '1.0',
        ]);
    });

    // Authentication
    Route::post('/auth/register', [AppAuthController::class, 'register'])
        ->middleware('throttle:10,1');

    Route::post('/auth/login', [AppAuthController::class, 'login'])
        ->middleware('throttle:10,1');

    // Public contributor directory
    Route::get('/contributors', [ContributorApiController::class, 'index']);

    // Protected application services
    Route::middleware('app.user')->group(function () {

        Route::get('/auth/me', [AppAuthController::class, 'me']);
        Route::post('/auth/logout', [AppAuthController::class, 'logout']);

        // Group Khatmah
        Route::post('/khatmahs', [KhatmahApiController::class, 'create'])
            ->middleware('throttle:10,1');

        Route::post('/khatmahs/join', [KhatmahApiController::class, 'join'])
            ->middleware('throttle:20,1');

        // Hifz challenges
        Route::post('/hifz/challenges', [HifzApiController::class, 'create'])
            ->middleware('throttle:10,1');

        Route::post('/hifz/join', [HifzApiController::class, 'join'])
            ->middleware('throttle:20,1');

        // Waqf statistics
        Route::get('/waqf/stats', [WaqfApiController::class, 'stats']);

        Route::post('/waqf/activity', [WaqfApiController::class, 'addActivity'])
            ->middleware('throttle:60,1');

        // Contributor registration
        Route::post('/contributors', [ContributorApiController::class, 'store'])
            ->middleware('throttle:5,1');
    });
});


// ITQAN_GAMIFICATION_TASKS_API_V1

Route::prefix('v1/gamification')
    ->middleware('app.user')
    ->group(function () {
        Route::get('/tasks', [\App\Http\Controllers\Api\GamificationTaskController::class, 'index']);
    });
// END ITQAN_GAMIFICATION_TASKS_API_V1


// ITQAN_GAMIFICATION_JOURNEY_API_V1

Route::prefix('v1/gamification')
    ->middleware('app.user')
    ->group(function () {
        Route::get('/journey', [\App\Http\Controllers\Api\GamificationJourneyController::class, 'index']);
    });
// END ITQAN_GAMIFICATION_JOURNEY_API_V1


// ITQAN_GAMIFICATION_ACHIEVEMENTS_API_V1

Route::prefix('v1/gamification')
    ->middleware('app.user')
    ->group(function () {
        Route::get('/achievements', [\App\Http\Controllers\Api\GamificationAchievementController::class, 'index']);
    });
// END ITQAN_GAMIFICATION_ACHIEVEMENTS_API_V1


// ITQAN_GAMIFICATION_STREAK_API_V1

Route::prefix('v1/gamification')
    ->middleware('app.user')
    ->group(function () {
        Route::get('/streak', [\App\Http\Controllers\Api\GamificationStreakController::class, 'index']);
    });
// END ITQAN_GAMIFICATION_STREAK_API_V1


// ITQAN_GAMIFICATION_REFERRALS_API_V1

Route::prefix('v1/gamification/referrals')->group(function () {
    Route::post('/visit', [
        \App\Http\Controllers\Api\GamificationReferralController::class,
        'visit'
    ])->middleware('throttle:20,1');

    Route::middleware('app.user')->group(function () {
        Route::get('/', [
            \App\Http\Controllers\Api\GamificationReferralController::class,
            'index'
        ]);

        Route::post('/attribute', [
            \App\Http\Controllers\Api\GamificationReferralController::class,
            'attribute'
        ])->middleware('throttle:10,1');
    });
});

// END ITQAN_GAMIFICATION_REFERRALS_API_V1


// ITQAN_GAMIFICATION_ACTIVITIES_API_V1
Route::prefix('v1/gamification')
    ->middleware(['app.user', 'throttle.gamification'])
    ->group(function () {
        Route::post('/activities', [\App\Http\Controllers\Api\GamificationActivityController::class, 'store']);
    });
// END ITQAN_GAMIFICATION_ACTIVITIES_API_V1


// ITQAN_PROFILE_LEADERBOARD_V1
Route::prefix('v1/gamification')
    ->middleware('app.user')
    ->group(function () {
        Route::get('/profile', [\App\Http\Controllers\Api\GamificationProfileController::class, 'index']);
        Route::get('/leaderboard', [\App\Http\Controllers\Api\GamificationLeaderboardController::class, 'index']);
    });
// END ITQAN_PROFILE_LEADERBOARD_V1


// ITQAN_PROFILE_LEADERBOARD_V1
Route::prefix('v1/gamification')
    ->middleware('app.user')
    ->group(function () {
        Route::get('/profile', [\App\Http\Controllers\Api\GamificationProfileController::class, 'index']);
        Route::get('/leaderboard', [\App\Http\Controllers\Api\GamificationLeaderboardController::class, 'index']);
    });
// END ITQAN_PROFILE_LEADERBOARD_V1


// ITQAN_CIRCLES_API_V1
Route::prefix('v1/circles')->group(function () {
    Route::get('/types', [\App\Http\Controllers\Api\CircleApiController::class, 'types']);

    Route::middleware('app.user')->group(function () {
        Route::get('/my', [\App\Http\Controllers\Api\CircleApiController::class, 'my']);
        Route::post('/', [\App\Http\Controllers\Api\CircleApiController::class, 'create']);
        Route::get('/{uuid}', [\App\Http\Controllers\Api\CircleApiController::class, 'show']);
        Route::post('/{uuid}/leave', [\App\Http\Controllers\Api\CircleApiController::class, 'leave']);
        Route::post('/{uuid}/invitations', [\App\Http\Controllers\Api\CircleApiController::class, 'invite']);
    });
});

Route::prefix('v1/invitations')->group(function () {
    Route::post('/preview', [\App\Http\Controllers\Api\CircleApiController::class, 'previewInvitation']);
    Route::middleware('app.user')->group(function () {
        Route::post('/redeem', [\App\Http\Controllers\Api\CircleApiController::class, 'redeemInvitation']);
    });
});
// END ITQAN_CIRCLES_API_V1


// ITQAN_CIRCLES_ALIASES — support multiple client conventions
Route::prefix('v1')->middleware('app.user')->group(function () {
    // Alias: GET /circles (some clients use this instead of /circles/my)
    Route::get('/circles', [\App\Http\Controllers\Api\CircleApiController::class, 'my']);

    // Alias: GET /my-circles
    Route::get('/my-circles', [\App\Http\Controllers\Api\CircleApiController::class, 'my']);

    // Alias: POST /circles/create (some clients)
    Route::post('/circles/create', [\App\Http\Controllers\Api\CircleApiController::class, 'create']);
});
// END ITQAN_CIRCLES_ALIASES


// ITQAN_CIRCLES_DASHBOARD
Route::prefix('v1/circles')->middleware('app.user')->group(function () {
    Route::get('/{uuid}/dashboard', [\App\Http\Controllers\Api\CircleApiController::class, 'dashboard']);
});
// END ITQAN_CIRCLES_DASHBOARD


// ITQAN_CIRCLES_MEMBERS_ACTIVITIES_WHISPERS
Route::prefix('v1/circles')->middleware('app.user')->group(function () {
    Route::get('/{uuid}/members', [\App\Http\Controllers\Api\CircleApiController::class, 'members']);
    Route::get('/{uuid}/activities', [\App\Http\Controllers\Api\CircleApiController::class, 'activities']);
    Route::get('/{uuid}/whispers', [\App\Http\Controllers\Api\CircleApiController::class, 'whispers']);
});
// END ITQAN_CIRCLES_MEMBERS_ACTIVITIES_WHISPERS


// ITQAN_CIRCLES_WHISPERS_V2
Route::prefix('v1')->group(function () {
    Route::get('/whisper-templates', [\App\Http\Controllers\Api\CircleApiController::class, 'whisperTemplates']);
});

Route::prefix('v1/circles')->middleware('app.user')->group(function () {
    Route::post('/{uuid}/whispers', [\App\Http\Controllers\Api\CircleApiController::class, 'sendWhisper']);
});
// END ITQAN_CIRCLES_WHISPERS_V2


// ITQAN_CIRCLES_TASKS
Route::prefix('v1/circles')->middleware('app.user')->group(function () {
    Route::post('/{uuid}/tasks', [\App\Http\Controllers\Api\CircleApiController::class, 'createTask']);
    Route::get('/{uuid}/tasks', [\App\Http\Controllers\Api\CircleApiController::class, 'listTasks']);
    Route::get('/{uuid}/tasks/overview', [\App\Http\Controllers\Api\CircleApiController::class, 'tasksOverview']);
});

Route::prefix('v1/circle-tasks')->middleware('app.user')->group(function () {
    Route::post('/{taskUuid}/complete', [\App\Http\Controllers\Api\CircleApiController::class, 'completeTask']);
});
// END ITQAN_CIRCLES_TASKS

// FIREBASE & FCM
Route::post('/v1/auth/firebase', [\App\Http\Controllers\Api\AppAuthController::class, 'firebaseLogin']);
Route::middleware('app.user')->group(function () {
    Route::post('/v1/me/push-installations', [\App\Http\Controllers\Api\CircleApiController::class, 'registerPush']);
    Route::get('/v1/me/tasks', [\App\Http\Controllers\Api\MeController::class, 'tasks']);
    Route::patch('/v1/me/locale', [\App\Http\Controllers\Api\MeController::class, 'updateLocale']);
    Route::delete('/v1/me/push-installations/{installationId}', [\App\Http\Controllers\Api\CircleApiController::class, 'unregisterPush']);
});
// END FIREBASE & FCM

// ═══════════════════════════════════════════════════════════
// DIRECT INVITATIONS (Phase A)
// ═══════════════════════════════════════════════════════════
Route::prefix('v1')->middleware('app.user')->group(function () {
    Route::get('/circles/{uuid}/search-user', [\App\Http\Controllers\Api\DirectInvitationController::class, 'searchUser'])
        ->middleware('throttle:30,1');
    Route::post('/circles/{uuid}/direct-invitations', [\App\Http\Controllers\Api\DirectInvitationController::class, 'send'])
        ->middleware('throttle:20,1');
    Route::get('/me/invitations', [\App\Http\Controllers\Api\DirectInvitationController::class, 'myInvitations']);
    Route::post('/me/invitations/{uuid}/accept', [\App\Http\Controllers\Api\DirectInvitationController::class, 'accept']);
    Route::post('/me/invitations/{uuid}/decline', [\App\Http\Controllers\Api\DirectInvitationController::class, 'decline']);
});

// ═══════════════════════════════════════════════════════════
// INNOVATIVE TASK ACTIONS (Phase 1)
// ═══════════════════════════════════════════════════════════
Route::prefix('v1')->middleware('app.user')->group(function () {
    Route::get('/me/tasks/{uuid}', [\App\Http\Controllers\Api\InnovativeTaskController::class, 'show']);
    Route::post('/me/tasks/{uuid}/increment', [\App\Http\Controllers\Api\InnovativeTaskController::class, 'increment'])
        ->middleware('throttle:120,1');
    Route::post('/me/tasks/{uuid}/pass', [\App\Http\Controllers\Api\InnovativeTaskController::class, 'pass'])
        ->middleware('throttle:30,1');
    Route::post('/me/tasks/{uuid}/complete', [\App\Http\Controllers\Api\InnovativeTaskController::class, 'complete']);
});

// ═══════════════════════════════════════════════════════════
// KHATMAH (Phase 2.1) — ختمة قرآن جماعية
// ═══════════════════════════════════════════════════════════
Route::prefix('v1')->middleware('app.user')->group(function () {
    Route::post('/circles/{uuid}/khatmahs', [\App\Http\Controllers\Api\KhatmahController::class, 'create'])
        ->middleware('throttle:10,1');
    Route::get('/circles/{uuid}/khatmahs', [\App\Http\Controllers\Api\KhatmahController::class, 'index']);
    Route::get('/khatmahs/{uuid}', [\App\Http\Controllers\Api\KhatmahController::class, 'show']);
    Route::post('/khatmah-assignments/{uuid}/complete', [\App\Http\Controllers\Api\KhatmahController::class, 'completePart'])
        ->middleware('throttle:30,1');
});

// ═══════════════════════════════════════════════════════════
// PHASE 2.2 + 2.3 + 2.4 — Dua + Question + Study
// ═══════════════════════════════════════════════════════════
Route::prefix('v1')->middleware('app.user')->group(function () {
    // 2.2 Dua
    Route::post('/circles/{uuid}/dua-requests', [\App\Http\Controllers\Api\DuaController::class, 'create'])->middleware('throttle:10,1');
    Route::get('/circles/{uuid}/dua-requests', [\App\Http\Controllers\Api\DuaController::class, 'index']);
    Route::post('/dua-requests/{uuid}/pray', [\App\Http\Controllers\Api\DuaController::class, 'pray'])->middleware('throttle:60,1');
    Route::patch('/dua-requests/{uuid}/mark-answered', [\App\Http\Controllers\Api\DuaController::class, 'markAnswered']);
    // 2.3 Daily Question
    Route::post('/circles/{uuid}/daily-questions', [\App\Http\Controllers\Api\DailyQuestionController::class, 'create'])->middleware('throttle:10,1');
    Route::get('/circles/{uuid}/daily-questions/today', [\App\Http\Controllers\Api\DailyQuestionController::class, 'today']);
    Route::post('/daily-questions/{uuid}/answer', [\App\Http\Controllers\Api\DailyQuestionController::class, 'answer'])->middleware('throttle:30,1');
    // 2.4 Study Sessions
    Route::post('/circles/{uuid}/study-sessions', [\App\Http\Controllers\Api\StudySessionController::class, 'create'])->middleware('throttle:10,1');
    Route::get('/circles/{uuid}/study-sessions', [\App\Http\Controllers\Api\StudySessionController::class, 'index']);
    Route::post('/study-sessions/{uuid}/join', [\App\Http\Controllers\Api\StudySessionController::class, 'join'])->middleware('throttle:30,1');
    Route::post('/study-sessions/{uuid}/leave', [\App\Http\Controllers\Api\StudySessionController::class, 'leave']);
});
