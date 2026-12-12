IFS=, read -ra f < line.txt
printf '%s\n' "${f[2]}" > out.txt
