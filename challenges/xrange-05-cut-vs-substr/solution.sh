cut -c 3-5 codes.txt > cut.txt
while read -r l; do echo "${l:2:3}"; done < codes.txt > bash.txt
