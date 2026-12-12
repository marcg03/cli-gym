ip -br link | awk '{ print $1 }' > out.txt
