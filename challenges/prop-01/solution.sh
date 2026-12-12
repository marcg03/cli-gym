findmnt -rn -o TARGET,PROPAGATION | awk '$2 != "shared" { print $1 }' > out.txt
