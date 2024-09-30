#!/bin/bash

cd /var/www/html

cat /config/apps | while read APP; do
	echo "Installing $APP app..."
	./occ app:install "$APP"
done

