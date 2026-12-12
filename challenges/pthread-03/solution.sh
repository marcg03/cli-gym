sed -i 's|^static long counter;|static long counter;\nstatic pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;|' counter.c
sed -i 's|^        counter++;|        { pthread_mutex_lock(\&lock); counter++; pthread_mutex_unlock(\&lock); }|' counter.c
