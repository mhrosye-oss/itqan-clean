<?php

namespace App\Http\Middleware;

use App\Services\Gamification\GamificationSecurityService;
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\RateLimiter;
use Symfony\Component\HttpFoundation\Response;

class ThrottleGamificationActivity
{
    public function handle(Request $request, Closure $next): Response
    {
        $user = $request->attributes->get('app_user');

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'تعذر تحديد هوية المستخدم.',
            ], 401);
        }

        $userId = (int) $user->id;
        $activityType = (string) $request->input('activity_type', 'unknown');

        // الحدود الأولية قابلة للضبط بعد مراقبة الاستخدام الحقيقي.
        $maximumAttempts = $activityType === 'share' ? 5 : 30;

        $key = 'itqan:gamification:activity:'
            . $userId . ':' . hash('sha256', $activityType);

        if (RateLimiter::tooManyAttempts($key, $maximumAttempts)) {
            app(GamificationSecurityService::class)->log(
                $userId,
                'activity_rate_limit_exceeded',
                $activityType,
                [
                    'limit_per_minute' => $maximumAttempts,
                    'retry_after_seconds' => RateLimiter::availableIn($key),
                ]
            );

            return response()->json([
                'success' => false,
                'code' => 'ACTIVITY_RATE_LIMIT',
                'message' => 'تم تسجيل عدد كبير من الطلبات خلال وقت قصير. حاول بعد قليل.',
                'retry_after' => RateLimiter::availableIn($key),
            ], 429);
        }

        RateLimiter::hit($key, 60);

        return $next($request);
    }
}
