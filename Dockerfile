# PHP 8.3 + Apache
FROM php:8.3-apache

# Apache の mod_rewrite 有効化
RUN a2enmod rewrite

# 作業ディレクトリ
WORKDIR /var/www/html

# ソースコードをコンテナにコピー
COPY ./src /var/www/html

# 必要なら PHP 拡張を追加 (例: mysqli, pdo_mysql)
RUN docker-php-ext-install mysqli pdo_mysql
