#!/bin/bash

echo "🔄 Pulling latest changes..."
git pull

echo "🧹 Clearing Laravel caches..."
php artisan config:clear
php artisan cache:clear
php artisan route:clear
php artisan view:clear
php artisan optimize:clear

php artisan migrate:refresh --seed  
php artisan fill:ingredient-recipe


echo "🚀 Starting Laravel server..."
php artisan serve
