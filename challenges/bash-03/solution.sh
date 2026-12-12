errors() { grep -c ERROR "$1"; }
n=$(errors app.log)
echo "app.log: $n errors" > out.txt
