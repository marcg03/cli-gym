cat > ask.sh <<'EOF'
#!/usr/bin/env bash
printf 'Password: '
saved=$(stty -g)
trap 'stty "$saved"' EXIT
stty -echo
IFS= read -r pw
echo
printf '%s\n' "$pw" > pw.txt
EOF
