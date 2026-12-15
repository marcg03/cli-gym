for f in logs/*.log; do
  if grep -q FATAL "$f"; then echo "$f yes"; else echo "$f no"; fi
done > out.txt
