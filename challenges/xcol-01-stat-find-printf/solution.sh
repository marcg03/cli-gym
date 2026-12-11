(cd files && stat -c '%n %s' *) > stat.txt
find files -type f -printf '%f %s\n' > find.txt
