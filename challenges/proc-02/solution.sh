tr '\0' '\n' < /proc/$(pgrep -x hog)/environ | sed -n 's/^MODE=//p' > out.txt
