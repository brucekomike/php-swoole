FROM php:8.2-fpm

# Install dependencies and Swoole extension
RUN apt-get update && apt-get install -y \
    libssl-dev \
    libbrotli-dev \
    && pecl install swoole \
    && docker-php-ext-enable swoole \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html
