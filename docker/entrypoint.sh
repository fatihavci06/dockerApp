#!/bin/sh

# Laravel için storage ve cache izinlerini ayarla (Zaten Dockerfile'da yapıldığı için gerek yok)

# Sadece PHP-FPM'i başlat
exec php-fpm
