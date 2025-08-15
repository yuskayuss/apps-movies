
FROM php:8.2-fpm-alpine



RUN apk add --no-cache \
    git \
    libpng-dev \
    libjpeg-turbo-dev \
    libwebp-dev \
    libzip-dev \
    postgresql-dev \
    oniguruma-dev \
    nginx


RUN docker-php-ext-install pdo_pgsql mbstring exif pcntl bcmath gd zip


COPY --from=composer:latest /usr/bin/composer /usr/bin/composer


WORKDIR /var/www


COPY . .


RUN composer install --no-dev --optimize-autoloader


RUN cp .env.example .env
RUN php artisan key:generate
RUN php artisan config:cache
RUN php artisan route:cache


RUN chown -R www-data:www-data /var/www/storage /var/www/bootstrap/cache
RUN chmod -R 775 /var/www/storage /var/www/bootstrap/cache


RUN rm /etc/nginx/conf.d/default.conf


COPY .docker/nginx/nginx.conf /etc/nginx/conf.d/default.conf


COPY .docker/run.sh /usr/local/bin/run.sh
RUN chmod +x /usr/local/bin/run.sh


EXPOSE 80


CMD ["/usr/local/bin/run.sh"]
