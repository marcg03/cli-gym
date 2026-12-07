cat > greet.sh <<'EOF'
#!/usr/bin/env bash
echo "$(tput setaf 2)ok$(tput sgr0)"
EOF
