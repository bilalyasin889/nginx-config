#!/bin/bash
set -e

# Remove the default Nginx config to prevent port 80 conflicts
if [ -f /etc/nginx/sites-enabled/default ]; then
    echo "Removing default Nginx config..."
    rm /etc/nginx/sites-enabled/default
fi

# Link config from available to enabled
ln -sf /etc/nginx/sites-available/reverse-proxy.conf /etc/nginx/sites-enabled/reverse-proxy.conf

nginx -t

systemctl reload nginx

echo "Nginx reverse proxy updated and reloaded successfully."