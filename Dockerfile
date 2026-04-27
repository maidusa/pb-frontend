FROM php:8.4-cli-bookworm

ARG NODE_MAJOR=20

WORKDIR /var/www/html

ENV COMPOSER_ALLOW_SUPERUSER=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git \
        libonig-dev \
        libsqlite3-dev \
        libxml2-dev \
        unzip \
        gnupg \
    && curl -fsSL https://deb.nodesource.com/setup_${NODE_MAJOR}.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && docker-php-ext-install bcmath mbstring pdo_sqlite \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

COPY . .

EXPOSE 8001 5173

CMD ["sh", "/var/www/html/docker/start-container.sh"]
