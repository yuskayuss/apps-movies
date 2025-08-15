# Gunakan image dasar PHP yang sudah ada
FROM php:8.2-fpm-alpine

# Instal dependensi sistem yang dibutuhkan untuk Laravel
RUN apk add --no-cache \
    nginx \
    ... # dependensi lain seperti mysql-client, git, dsb.

# Hapus konfigurasi Nginx default (jika ada, kalau tidak, perintah ini akan diabaikan)
# Ini adalah cara yang lebih aman menggunakan shell
RUN if [ -f /etc/nginx/conf.d/default.conf ]; then rm /etc/nginx/conf.d/default.conf; fi

# Salin file konfigurasi Nginx kustom Anda ke dalam container
COPY .docker/nginx/nginx.conf /etc/nginx/conf.d/default.conf

# ... sisa Dockerfile Anda