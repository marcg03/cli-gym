# Scripts need the execute bit, and a bash the self-test can find.
chmod +x check-host scan.sh
[ -e /usr/bin/env ] || sed -i "1s|^#!/usr/bin/env bash|#!$(command -v bash)|" check-host scan.sh
true
