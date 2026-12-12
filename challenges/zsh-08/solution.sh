zsh -f <<'EOF'
print -l ${(s.:.)PATH} > out.txt
EOF
