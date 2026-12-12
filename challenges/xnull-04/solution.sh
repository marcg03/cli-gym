find in -type f -print0 | while IFS= read -r -d '' f; do
  wc -c < "$f"
done > out.txt
