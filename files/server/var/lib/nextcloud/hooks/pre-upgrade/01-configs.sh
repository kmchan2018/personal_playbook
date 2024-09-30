#!/bin/bash

cd /var/www/html

if [[ -f /config/local.config.php ]]; then
	echo "Symlinking local.config.php to nextcloud..."
	ln -sf /config/local.config.php /var/www/html/config/local.config.php
else
	echo "Removing local.config.php from nextcloud..."
	rm -f /var/www/html/config/local.config.php
fi

