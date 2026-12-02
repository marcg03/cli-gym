filefrag -v /mnt/swapfile | awk '$1 == "0:" { sub(/\.\./, "", $4); print $4 }' > out.txt
