chmod +x countdown
[ -e /usr/bin/env ] || sed -i "1s|^#!/usr/bin/env bash|#!$(command -v bash)|" countdown
script -q -T demo.tm -c ./countdown demo.log > /dev/null
rm countdown
