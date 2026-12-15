sed -i -e 's/^while read -r host; do$/while read -r host <\&3; do/' -e 's/^done < hosts.txt$/done 3< hosts.txt/' scan.sh
./scan.sh < /dev/null > report.txt
