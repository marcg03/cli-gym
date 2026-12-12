# Scripts need the execute bit, and a bash the self-test can find.
chmod +x launch.sh server 
[ -e /usr/bin/env ] || sed -i "1s|^#!/usr/bin/env bash|#!$(command -v bash)|" launch.sh server 
