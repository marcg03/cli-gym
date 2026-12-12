# Answer: Wait on a condition variable

```c
/* waiter */                          /* producer */
pthread_mutex_lock(&m);               pthread_mutex_lock(&m);
while (!ready)                        ready = 1;
    pthread_cond_wait(&cv, &m);       pthread_cond_signal(&cv);
pthread_mutex_unlock(&m);             pthread_mutex_unlock(&m);
```

- `pthread_cond_wait` unlocks the mutex, sleeps, and locks it again when woken.
- Always in a `while` on the condition: wakeups can be spurious, or another
  thread got there first.
- `signal` wakes one waiter, `broadcast` all. POSIX.

**Remember:** `while (!cond) pthread_cond_wait(&cv, &m);`
