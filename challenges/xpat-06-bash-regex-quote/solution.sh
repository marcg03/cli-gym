re='^[A-Z]{2}-[0-9]{4}$'
while read -r id; do
  if [[ $id =~ $re ]]; then echo "$id"; fi
done < ids.txt > out.txt
