# Answer: Fix a race with a mutex

```c
static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
...
pthread_mutex_lock(&lock);
counter++;
pthread_mutex_unlock(&lock);
```

- Only one thread at a time holds the mutex; the others wait in `lock`. Keep
  the locked part short.
- For a lone counter an atomic is cheaper: `__atomic_fetch_add(&counter, 1,
  __ATOMIC_RELAXED)` or C11 `atomic_long`.
- POSIX.

**Remember:** `pthread_mutex_lock` / `unlock` around shared data.
