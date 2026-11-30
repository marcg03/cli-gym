zsh -f <<'EOF'
fruits=(apple banana cherry)
print $fruits[1] > out.txt
EOF
