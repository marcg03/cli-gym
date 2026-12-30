cat > ship.sh <<'EOF'
#!/bin/sh
# Every second, sends what is new in app.log.
while sleep 1; do
  ./send
done < app.log
EOF
