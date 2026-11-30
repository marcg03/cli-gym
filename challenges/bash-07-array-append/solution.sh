source servers.sh
servers+=('web 3' backup)
printf '%s\n' "${servers[@]}" > out.txt
