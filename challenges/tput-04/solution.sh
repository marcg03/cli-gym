cat > warn.sh <<'EOF'
#!/usr/bin/env bash
echo "$(tput bold)Warning:$(tput sgr0) disk almost full"
EOF
