cat > progress.sh <<'EOF'
#!/usr/bin/env bash
for p in 10 20 30 40 50 60 70 80 90 100; do
    printf '\r%s%%' "$p"
    tput el
    sleep 0.1
done
echo
EOF
