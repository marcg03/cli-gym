tac trace.txt | grep 'openat.*ENOENT' | head -n 1 | cut -d'"' -f2 > out.txt
