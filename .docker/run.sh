#!/bin/sh

# Jalankan PHP-FPM di latar belakang
php-fpm &

# Jalankan Nginx di latar depan
nginx -g 'daemon off;'