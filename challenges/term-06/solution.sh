cat > copy.sh <<'EOF'
#!/usr/bin/env bash
printf '\e]52;c;%s\a' "$(printf %s "$1" | base64 -w0)"
EOF
