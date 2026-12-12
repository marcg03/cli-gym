while read -r f; do
  grep -qs secret "$f"
  if [ $? -eq 1 ]; then echo "$f"; fi
done < files.txt > out.txt
