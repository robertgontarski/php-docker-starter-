FROM php:8.4-fpm AS php_builder

ENV COMPOSER_ALLOW_SUPERUSER=1

RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

RUN id -u www-data &>/dev/null || useradd -m www-data

RUN apt-get update && apt-get install -y \
    git \
    zip \
    zlib1g-dev \
    libzip-dev \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    vim \
    pkg-config \
    libonig-dev \
    libxml2-dev \
    librabbitmq-dev \
    libssl-dev \
    libpq-dev \
    autoconf \
    supervisor \
    cron

RUN pecl install amqp redis

RUN docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install zip sockets gd pdo_pgsql pgsql bcmath \
    && docker-php-ext-enable amqp redis

RUN apt-get clean && rm -rf /var/lib/apt/lists/*

FROM php_builder

WORKDIR /var/www

RUN mkdir -p /var/log/supervisor /var/log/cron

CMD ["/usr/bin/supervisord", "-n"]