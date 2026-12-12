cat > report.sh <<'EOF'
#!/usr/bin/env bash
if [ -t 1 ]; then
    printf '\e[31mERROR\e[0m\n'
else
    echo ERROR
fi
EOF
