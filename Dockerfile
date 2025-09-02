FROM php:8.3-apache

RUN a2enmod rewrite

# ビルドに必要なツールをインストール
RUN apt-get update && apt-get install -y \
        libzip-dev \
        libicu-dev \
        libonig-dev \
        zlib1g-dev \
        build-essential \
        autoconf \
        pkg-config \
    && docker-php-ext-install \
        pdo_mysql \
        mbstring \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

COPY ./src /var/www/html
