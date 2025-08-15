
FROM php:8.2-fpm-alpine


RUN apk add --no-cache \
    git \
    libpng-dev \
    libjpeg-turbo-dev \
    libwebp-dev \
    libzip-dev \
    postgresql-dev \
    oniguruma-dev


RUN docker-php-ext-install pdo_pgsql mbstring exif pcntl bcmath gd zip


COPY --from=composer:latest /usr/bin/composer /usr/bin/composer


WORKDIR /var/www


COPY composer.json composer.lock ./


RUN composer install --no-dev --optimize-autoloader


COPY . .


RUN cp .env.example .env


RUN php artisan key:generate
RUN php artisan config:cache
RUN php artisan route:cache

RUN chown -R www-data:www-data /var/www/storage /var/www/bootstrap/cache
RUN chmod -R 775 /var/www/storage /var/www/bootstrap/cache


EXPOSE 9000


CMD ["php-fpm"]
