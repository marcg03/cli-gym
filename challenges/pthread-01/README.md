# Answer: Wait for threads to finish

```c
for (int i = 0; i < 4; i++)
    pthread_join(t[i], NULL);     /* wait for thread i, collect its return value */
```

```sh
gcc -pthread -o workers workers.c
```

- Returning from `main` ends the process, and every thread with it.
  `pthread_join` is to threads what `wait` is to child processes.
- A thread nobody joins should be `pthread_detach`ed, or it leaks like a zombie.
- POSIX.

**Remember:** `pthread_join(t, NULL)`.
