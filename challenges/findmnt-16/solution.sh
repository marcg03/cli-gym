findmnt -rn -o TARGET,FSROOT | awk '$2 != "/" { print $1 }' > out.txt
