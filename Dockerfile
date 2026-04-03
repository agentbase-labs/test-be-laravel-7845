FROM php:8.2-cli
WORKDIR /app
RUN apt-get update && apt-get install -y unzip git && curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer
COPY composer.json .
RUN composer install --no-dev --optimize-autoloader 2>/dev/null || true
COPY . .
EXPOSE 10000
CMD ["php", "-S", "0.0.0.0:10000", "-t", "public"]