# Gunakan image dasar PHP
FROM php:8.2-fpm-alpine

# Instal dependensi sistem, termasuk Nginx dan lainnya
RUN apk add --no-cache \
    nginx \
    mysql-client \
    git \
    libpng-dev \
    libjpeg-turbo-dev \
    libxml2-dev

# Konfigurasi PHP FPM (opsional, sesuaikan kebutuhan)
COPY .docker/php/php.ini /usr/local/etc/php/php.ini

# Hapus konfigurasi Nginx default
RUN if [ -f /etc/nginx/conf.d/default.conf ]; then rm /etc/nginx/conf.d/default.conf; fi

# Salin konfigurasi Nginx kustom
COPY .docker/nginx/nginx.conf /etc/nginx/conf.d/default.conf

# Set direktori kerja aplikasi
WORKDIR /var/www/html

# Salin semua file aplikasi Laravel
COPY . /var/www/html

# Atur hak akses folder storage dan cache
RUN chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache
RUN chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache

# Expose port untuk Nginx
EXPOSE 80

# Jalankan PHP-FPM dan Nginx
CMD sh -c "php-fpm && nginx -g 'daemon off;'"

