getent passwd | awk -F: '$3 == 1000 && $1 != "alice" { print $1 }' > out.txt
