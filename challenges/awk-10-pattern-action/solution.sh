awk '/ERROR/ {print $1}' app.log > out.txt
