cat > confirm.sh <<'EOF'
#!/usr/bin/env bash
printf 'Delete the old backups? [y/n] '
saved=$(stty -g)
stty -icanon -echo min 1
key=$(dd bs=1 count=1 2>/dev/null)
stty "$saved"
echo
if [ "$key" = y ]; then echo yes > answer.txt; else echo no > answer.txt; fi
EOF
