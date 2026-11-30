zsh -f <<'EOF'
files=(*.bak(N))
print $#files > out.txt
EOF
