# PHP-FPM için base imaj
FROM php:8.3-fpm-alpine

# ... (apk update, build-deps, php-ext-install satırları aynı kalacak) ...
RUN apk update && apk upgrade --no-cache \
    # Gerekli derleme araçları (pecl/redis için)
    && apk add --no-cache --virtual .build-deps \
        $PHPIZE_DEPS \
        autoconf \
        g++ \
        make \
    # Uygulama ve sistem paketleri (nginx'i kaldırdık)
    && apk add --no-cache \
        postgresql-dev \
        git \
        curl \
        libpq \
    \
    # PHP Uzantıları kurulumu
    && docker-php-ext-install pdo pdo_pgsql \
    && pecl install redis \
    && docker-php-ext-enable redis \
    \
    # Derleme bağımlılıklarını temizle
    && apk del .build-deps

# Composer'ı yükle
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Çalışma dizinini ayarla
WORKDIR /var/www/html

# Geliştirme sırasında dosya izinlerini yönetmek için bir kullanıcı oluştur
RUN addgroup -g 1000 laravel \
    && adduser -u 1000 -G laravel -g "Laravel User" -s /bin/sh -D laravel

# Uygulama kodunu kopyala
COPY . .

# Composer bağımlılıklarını yükle
RUN composer install --no-dev --optimize-autoloader --no-interaction --prefer-dist --ignore-platform-reqs

# Dosya ve dizin izinlerini ayarla
RUN chown -R laravel:laravel /var/www/html \
    && chmod -R 775 /var/www/html/storage \
    && chmod -R 775 /var/www/html/bootstrap/cache

# PHP-FPM'i başlatmak için bir giriş noktası betiği ayarla
COPY docker/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh
RUN composer install --no-dev --optimize-autoloader --no-interaction --prefer-dist --ignore-platform-reqs

# Laravel kullanıcısına geç
USER laravel

# Giriş noktası betiğini çalıştır (Sadece FPM)
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
EXPOSE 9000
