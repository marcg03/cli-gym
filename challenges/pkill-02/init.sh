pkill -f '/tmp/(worker|logger)' 2>/dev/null || true
rm -f /tmp/reopened
cat > /tmp/logger <<'EOF'
#!/bin/sh
trap 'echo reopened >> /tmp/reopened' HUP
while :; do sleep 1 & wait $!; done
EOF
chmod +x /tmp/logger
/tmp/logger >/dev/null 2>&1 < /dev/null &
sleep 0.5
