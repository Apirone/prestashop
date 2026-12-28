#!/bin/bash
NC='\033[0;m' # No Color
GREEN='\033[0;32m'

if [ ! -d './vendor' ]; then
    echo -e "${GREEN}Create vendor${NC}" >&2
    composer install --ignore-platform-reqs
else
    echo -e "${GREEN}Update vendor${NC}" >&2
    composer update --ignore-platform-reqs
fi

if [ ! -d './vendor/apirone/apirone-sdk-php/src/assets' ]; then
    exit
fi

echo -e "${GREEN}Start vendor assets update.${NC}" >&2
cp ./index.php ./vendor/index.php

mkdir -p ./views/img/currencies
cp ./index.php ./views/img/index.php
cp ./index.php ./views/img/currencies/index.php
cp ./vendor/apirone/apirone-sdk-php/src/assets/img/*.svg ./views/img/
cp ./vendor/apirone/apirone-sdk-php/src/assets/img/currencies/*.svg ./views/img/currencies/

cp ./vendor/apirone/apirone-sdk-php/src/assets/style.min.css ./views/css/style.min.css

mkdir -p ./views/js
cp ./index.php ./views/js/index.php
cat ./.header_stamp.txt ./vendor/apirone/apirone-sdk-php/src/assets/script.min.js > ./views/js/script.min.js

rm -fr ./vendor/apirone/apirone-sdk-php/src/assets
echo -e "${GREEN}Update finished.${NC}" >&2
