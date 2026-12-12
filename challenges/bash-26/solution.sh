sed -i 's/^while read -r h; do$/while read -r h || [ -n "$h" ]; do/' ping.sh
