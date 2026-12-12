ps -eo pid=,rss= --sort=-rss | head -n 1 | awk '{print $1}' > out.txt
