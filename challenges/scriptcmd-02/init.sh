chmod +x status
[ -e /usr/bin/env ] || sed -i "1s|^#!/usr/bin/env bash|#!$(command -v bash)|" status
