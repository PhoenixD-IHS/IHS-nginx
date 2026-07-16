#!/bin/bash

mkdir -p /etc/ssl/nginx

if [ ! "$(ls /etc/ssl/nginx)" ]; then
    # no certs provided, create self signed
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout /etc/ssl/nginx/privkey.pem -out /etc/ssl/nginx/fullchain.pem -batch
fi

if [ ! -f "/etc/ssl/nginx/privkey.pem" ]; then
    echo "SSL directory not empty, but no key file found. Make sure its filename is privkey.pem"
    exit 1
fi

if [ ! -f "/etc/ssl/nginx/fullchain.pem" ]; then
    echo "SSL directory not empty, but no crt file found. Make sure its filename is fullchain.pem"
    exit 1
fi

/docker-entrypoint.sh nginx -g "daemon off;"
