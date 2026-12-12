`sum.c` should print 50000005000000, but the threads race on `sum`. Fix the
pragma so that each thread sums on its own and the totals are combined.
