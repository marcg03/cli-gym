zsh -f <<'EOF'
for d in jan feb mar; do
  files=($d/*.bak(N))
  print "$d: $#files"
done > out.txt
EOF
