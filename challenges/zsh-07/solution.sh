zsh -f <<'EOF'
setopt extendedglob
print -l files/^*.log > out.txt
EOF
