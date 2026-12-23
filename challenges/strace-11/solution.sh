p=$(awk '/sensors\/cellar/ {print $1}' trace.txt)
sed -n "s/^$p .*read resumed>, \"\([0-9.]*\).n.*/\1/p" trace.txt > out.txt
