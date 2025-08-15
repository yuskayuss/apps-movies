# Gunakan base image resmi PHP versi 8.2 dengan Alpine Linux
# Alpine lebih ringan dan cepat
FROM php:8.2-fpm-alpine

# Setel direktori kerja di dalam container
WORKDIR /var/www/html

# Salin file php.ini yang kamu buat ke lokasi konfigurasi PHP
# Ini adalah langkah yang penting agar pengaturan kamu bisa dipakai
COPY php.ini /usr/local/etc/php/conf.d/

# Install dependensi yang dibutuhkan untuk Nginx, Git, dan Composer
# 'apk' adalah package manager di Alpine Linux
RUN apk add --no-cache \
    nginx \
    git \
    supervisor \
    openssl \
    libxml2-dev \
    oniguruma-dev \
    freetype-dev \
    libpng-dev \
    libjpeg-turbo-dev \
    postgresql-dev \
    libzip-dev \
    unzip \
    && rm -rf /var/cache/apk/*

# Install ekstensi PHP yang dibutuhkan oleh Laravel
# Ini akan mengaktifkan ekstensi seperti pdo, gd, exif, dll.
RUN docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd pdo_mysql exif pcntl bcmath mbstring zip

# Install Composer secara global
COPY --from=composer:2.6 /usr/bin/composer /usr/bin/composer

# Salin semua file dari folder proyek lokal (yang sama dengan Dockerfile)
# ke dalam direktori kerja container
COPY . .

# Jalankan Composer untuk menginstall dependensi proyek Laravel
# --ignore-platform-reqs agar tidak memeriksa versi PHP lokal
RUN composer install --no-dev --no-interaction --ignore-platform-reqs

# Buat file .env jika belum ada (hanya untuk memastikan)
RUN if [ ! -f .env ]; then cp .env.example .env; fi

# Berikan hak akses ke folder storage dan cache agar Laravel bisa menulis
RUN chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache \
    && chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache

# Atur Nginx agar bisa melayani file Laravel
COPY ./docker-config/nginx.conf /etc/nginx/conf.d/default.conf

# Bersihkan cache dan optimize config Laravel
RUN php artisan config:clear \
    && php artisan route:clear \
    && php artisan cache:clear \
    && php artisan view:clear

# Atur Supervisor untuk menjalankan PHP-FPM dan Nginx
COPY ./docker-config/supervisord.conf /etc/supervisord.conf

# Tampilkan port yang digunakan
EXPOSE 80

# Jalankan Supervisor saat container dimulai
CMD ["/usr/bin/supervisord", "-n", "-c", "/etc/supervisord.conf"]
