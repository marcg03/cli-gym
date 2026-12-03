# Scripts need the execute bit, and a bash the self-test can find.
chmod +x pair
[ -e /usr/bin/env ] || sed -i "1s|^#!/usr/bin/env bash|#!$(command -v bash)|" pair
