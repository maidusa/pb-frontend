#!/bin/sh
set -eu

cd /var/www/html

if [ ! -f .env ]; then
    cp .env.example .env
fi

php -r "file_exists('database/database.sqlite') || touch('database/database.sqlite');"

composer install --no-interaction
npm install

if ! grep -q '^APP_KEY=base64:' .env; then
    php artisan key:generate --force
fi

php artisan migrate --force

php artisan serve --host=0.0.0.0 --port="${APP_PORT:-8001}" &

exec npm run dev -- --host 0.0.0.0 --port "${VITE_PORT:-5173}"

