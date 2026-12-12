n=$(wc -l < queue.txt)
if [ "$n" -gt 10 ]; then echo busy; else echo quiet; fi > out.txt
