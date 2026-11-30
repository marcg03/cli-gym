zsh -f <<'EOF'
csv=red,green,blue
print -l ${(s:,:)csv} > out.txt
EOF
