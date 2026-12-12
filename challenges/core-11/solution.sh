while read -r prog status; do
    if [ "$status" -gt 128 ]; then echo "$prog $(kill -l "$status")"; fi
done < runs.txt > out.txt
