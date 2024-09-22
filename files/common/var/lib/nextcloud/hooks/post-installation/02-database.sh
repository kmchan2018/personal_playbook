#!/bin/bash

cd /var/www/html

echo "Fixing database problems..."
./occ db:add-missing-primary-keys
./occ db:add-missing-columns
./occ db:add-missing-indices

