Some iterations of the loop in `jobs.c` take much longer than others. Make
OpenMP hand out iterations dynamically, 4 at a time, to whichever thread is
free.
