`counter.c` should print 4000000 but four threads race on `counter`. Protect the
increment with a pthread mutex.
