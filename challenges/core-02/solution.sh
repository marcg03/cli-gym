gdb -q -batch -ex bt ./parse core 2>/dev/null | grep '^#' | sed 's/ in / /' | awk '{print $3}' | uniq > out.txt
