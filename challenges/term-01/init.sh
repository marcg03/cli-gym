chmod +x ask.sh
[ -e /usr/bin/env ] || sed -i "1s|^#!/usr/bin/env bash|#!$(command -v bash)|" ask.sh
