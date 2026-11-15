# ITQAN Runtime Documentation

## Queue
Driver from QUEUE_CONNECTION. Check: php artisan tinker --execute="echo config('queue.default');"

## Scheduler
php artisan schedule:list
Production cron: * * * * * cd /path && php artisan schedule:run >> /dev/null 2>&1

## Timezone
Current UTC. For Arabic audience: APP_TIMEZONE=Asia/Riyadh

## Locale
Current en. For Arabic: APP_LOCALE=ar, APP_FALLBACK_LOCALE=ar

## Production Cache
php artisan config:cache && php artisan route:cache && php artisan view:cache
Clear with: php artisan optimize:clear

## Testing
php artisan test
Uses SQLite :memory: from phpunit.xml - never touches production DB
