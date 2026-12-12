while read -r d; do echo "${d:5:2}"; done < dates.txt > out.txt
