# A job appends a line to app.log every second, so ls -l keeps changing.
pkill -f gym-appender 2>/dev/null || true
cat > /tmp/gym-appender <<'SH'
#!/bin/sh
i=0
while [ "$i" -lt 3600 ] && [ -d "$1" ]; do
    i=$((i + 1))
    echo "request $i served" >> "$1/app.log"
    sleep 1
done
SH
chmod +x /tmp/gym-appender
nohup /tmp/gym-appender "$PWD" >/dev/null 2>&1 < /dev/null &
