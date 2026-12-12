chmod +x report
[ -e /usr/bin/env ] || sed -i "1s|^#!/usr/bin/env bash|#!$(command -v bash)|" report
stty tostop
