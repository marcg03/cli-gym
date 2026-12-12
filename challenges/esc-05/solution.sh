cat > build.sh <<'EOF'
#!/usr/bin/env bash
echo 'working...'
sleep 1
printf '\e[1A\e[2Kdone\n'
EOF
