for j in jobs/*; do
  timeout 1 "$j"
  if [ $? -eq 124 ]; then echo "${j#jobs/}"; fi
done > out.txt
