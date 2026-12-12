declare -A port=([web]=80 [db]=5432 [cache]=6379)
echo "${port[db]}" > out.txt
