ps -eo pid= --sort=-rss | head -1 | tr -d ' ' > out.txt
