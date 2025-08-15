# Gunakan image dasar PHP versi 8.2 dengan FPM dan Alpine Linux
FROM php:8.2-fpm-alpine

# --- Bagian Instalasi Dependensi ---
# Perintah ini menginstal semua dependensi sistem yang dibutuhkan.
# Baris `RUN apk add --no-cache` menginstal paket-paket berikut:
# - nginx: Web server
# - mysql-client: Untuk berinteraksi dengan database MySQL
# - git: Untuk manajemen kode
# - libpng-dev, libjpeg-turbo-dev: Library untuk memproses gambar
# Kamu bisa tambahkan atau hapus paket lain di sini.
# Jangan lupa untuk menghapus baris `... # dependensi lain...` yang sebelumnya.
RUN apk add --no-cache \
    nginx \
    mysql-client \
    git \
    libpng-dev \
    libjpeg-turbo-dev \
    supervisor \
    openssl \
    oniguruma-dev \
    postgresql-dev \
    libxml2-dev

# --- Konfigurasi Nginx ---
# Hapus file konfigurasi Nginx default agar tidak bentrok.
RUN if [ -f /etc/nginx/conf.d/default.conf ]; then rm /etc/nginx/conf.d/default.conf; fi

# Salin konfigurasi Nginx kustom dari folder .docker ke dalam container.
COPY .docker/nginx/nginx.conf /etc/nginx/conf.d/default.conf

# --- Konfigurasi PHP FPM dan Supervisor ---
# Salin konfigurasi FPM dan Supervisor kustom.
COPY .docker/php/php.ini /usr/local/etc/php/php.ini
COPY .docker/supervisor/supervisord.conf /etc/supervisord.conf

# --- Pengaturan Aplikasi Laravel ---
# Salin semua file aplikasi Laravel ke direktori kerja di dalam container.
WORKDIR /var/www/html
COPY . /var/www/html

# Atur hak akses folder storage dan cache
RUN chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache
RUN chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache

# Expose port 80 untuk Nginx
EXPOSE 80

# Jalankan Nginx dan PHP-FPM dengan Supervisor
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisord.conf"]

