zsh -f <<'EOF'
source fruits.zsh
print -l $fruits[2,4] > out.txt
EOF
