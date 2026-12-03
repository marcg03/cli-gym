`counter.c` should print 4000000 but prints less, and a different number each
run. Build it with ThreadSanitizer, run it, and save the line number of the racy
access it reports to `out.txt`.
