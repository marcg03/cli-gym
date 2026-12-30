cat >> split.sh <<'EOF'
while read -r id type size; do
  head -c "$size" > "out/$id"
  read -r newline
done
EOF
git -C site cat-file --batch < ids.txt | ./split.sh
