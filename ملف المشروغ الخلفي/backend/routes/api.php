<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\GamificationController;
use App\Http\Controllers\ReferralController;
use App\Circles\Controllers\CircleApiController;
use App\Circles\Controllers\CircleAdminController;

/** @var \App\Http\Router $router */

// 1. مسارات المصادقة
$router->post('auth/login', [AuthController::class, 'login']);
$router->post('auth/register', [AuthController::class, 'register']);
$router->post('auth/google', [AuthController::class, 'google']);
$router->get('auth/me', [AuthController::class, 'me']);
$router->post('auth/logout', [AuthController::class, 'logout']);

// 2. مسارات الرحلة الإيمانية والـ Gamification
$router->get('gamification/profile', [GamificationController::class, 'getProfile']);
$router->get('gamification/tasks', [GamificationController::class, 'getTasks']);
$router->get('gamification/journey', [GamificationController::class, 'getJourney']);
$router->get('gamification/streak', [GamificationController::class, 'getStreak']);
$router->get('gamification/achievements', [GamificationController::class, 'getAchievements']);
$router->get('gamification/leaderboard', [GamificationController::class, 'getLeaderboard']);
$router->post('gamification/activities', [GamificationController::class, 'recordActivity']);

// 3. مسارات نظام كود الإحالة
$router->post('referral/verify', [ReferralController::class, 'verify']);
$router->get('referral/stats', [ReferralController::class, 'stats']);
$router->post('referral/apply', [ReferralController::class, 'apply']);

// 4. مسارات منظومة إتقان الموحدة للدوائر (Itqan Unified Circles)
$router->get('circle-types', [CircleApiController::class, 'types']);
$router->get('circles/my', [CircleApiController::class, 'myCircles']);
$router->post('circles', [CircleApiController::class, 'create']);
$router->get('circles/{uuid}', [CircleApiController::class, 'show']);
$router->get('circles/{uuid}/dashboard', [CircleApiController::class, 'dashboard']);
$router->delete('circles/{uuid}', [CircleApiController::class, 'deleteCircle']);

$router->get('circles/{uuid}/members', [CircleApiController::class, 'members']);
$router->post('circles/{uuid}/members/profile', [CircleApiController::class, 'createManagedProfile']);
$router->post('circles/{uuid}/leave', [CircleApiController::class, 'leaveCircle']);
$router->delete('circles/{uuid}/members/{memberUuid}', [CircleApiController::class, 'removeMember']);
$router->post('circles/{uuid}/members/{memberUuid}/role', [CircleApiController::class, 'assignRole']);

$router->post('circles/{uuid}/invitations', [CircleApiController::class, 'createInvitation']);
$router->post('invitations/preview', [CircleApiController::class, 'previewInvitation']);
$router->post('invitations/redeem', [CircleApiController::class, 'redeemInvitation']);

$router->get('circles/{uuid}/activities', [CircleApiController::class, 'activities']);
$router->post('circles/{uuid}/activities', [CircleApiController::class, 'createActivity']);
$router->post('activities/{uuid}/increment', [CircleApiController::class, 'incrementActivity']);

$router->get('whisper-templates', [CircleApiController::class, 'whisperTemplates']);
$router->get('circles/{uuid}/whispers', [CircleApiController::class, 'whispers']);
$router->post('circles/{uuid}/whispers', [CircleApiController::class, 'sendWhisper']);
$router->post('whispers/{uuid}/respond', [CircleApiController::class, 'respondWhisper']);

// 5. مسارات إدارة منصة الدوائر (Circle Web Admin API)
$router->get('admin/circles/overview', [CircleAdminController::class, 'overview']);
$router->get('admin/circles', [CircleAdminController::class, 'circles']);
$router->post('admin/circles/{uuid}/status', [CircleAdminController::class, 'toggleStatus']);
$router->get('admin/circles/logs', [CircleAdminController::class, 'auditLogs']);
