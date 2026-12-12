cat > .git/hooks/commit-msg <<'EOF'
#!/bin/sh
head -n 1 "$1" | grep -qE '^SHOP-[0-9]+: '
EOF
chmod +x .git/hooks/commit-msg
