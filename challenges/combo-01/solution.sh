du -sh data/*/ | sort -rh | head -n 3 | cut -f2 | sed 's#/$##' > out.txt
