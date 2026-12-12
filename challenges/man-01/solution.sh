man 3 printf | grep -o '<[a-z.]*>' | head -n 1 | tr -d '<>' > out.txt
