# Gunakan image PHP FPM 8.2 berbasis Alpine sebagai basis
FROM php:8.2-fpm-alpine

# Pasang dependensi sistem yang diperlukan untuk PHP dan Nginx
# `git` untuk kloning repositori, berbagai library untuk ekstensi PHP,
# dan `nginx` untuk server web.
RUN apk add --no-cache \
    git \
    libpng-dev \
    libjpeg-turbo-dev \
    libwebp-dev \
    libzip-dev \
    postgresql-dev \
    oniguruma-dev \
    nginx

# Pasang ekstensi PHP yang diperlukan untuk Laravel
RUN docker-php-ext-install pdo_pgsql mbstring exif pcntl bcmath gd zip

# Salin Composer dari image Composer resmi ke dalam image ini
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Atur direktori kerja ke folder aplikasi
WORKDIR /var/www

# Salin semua file proyek dari host ke dalam kontainer
COPY . .

# Jalankan Composer untuk menginstal dependensi tanpa dependensi development
RUN composer install --no-dev --optimize-autoloader

# Atur konfigurasi dasar Laravel
# Salin file `.env.example` ke `.env`
# Hasilkan kunci aplikasi
# Buat cache untuk konfigurasi dan rute
RUN cp .env.example .env
RUN php artisan key:generate
RUN php artisan config:cache
RUN php artisan route:cache

# Atur kepemilikan dan izin file agar Nginx dan PHP-FPM dapat menulis ke direktori
# `storage` dan `bootstrap/cache`.
RUN chown -R www-data:www-data /var/www/storage /var/www/bootstrap/cache
RUN chmod -R 775 /var/www/storage /var/www/bootstrap/cache

# Hapus konfigurasi Nginx default
RUN rm /etc/nginx/conf.d/default.conf

# Salin file konfigurasi Nginx kustom Anda ke dalam kontainer
COPY .docker/nginx/nginx.conf /etc/nginx/conf.d/default.conf

# Salin skrip `run.sh` ke dalam kontainer dan buat menjadi dapat dieksekusi
COPY .docker/run.sh /usr/local/bin/run.sh
RUN chmod +x /usr/local/bin/run.sh

# Ekspos port 80 untuk lalu lintas HTTP
EXPOSE 80

# Tentukan perintah default untuk menjalankan kontainer, yaitu skrip `run.sh`
CMD ["/usr/local/bin/run.sh"]
