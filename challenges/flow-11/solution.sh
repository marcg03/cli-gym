while IFS=, read -r name age; do echo "$name is $age"; done < people.csv > out.txt
