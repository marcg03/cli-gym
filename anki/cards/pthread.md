# pthreads

## create
What does `pthread_create` take?
---
`pthread_create(&tid, attr, fn, arg)`: the new thread runs `fn(arg)`, where `fn`
takes and returns `void *`. Build with `-pthread`.

## join-detach
`pthread_join` vs `pthread_detach`?
---
Join waits for a thread and collects its return value. Detach says nobody will
join: its resources are freed when it ends. Every thread needs one or the other.

## data-race
What is a data race?
---
Two threads access the same memory at the same time, at least one writes, and
nothing orders them. The result is undefined; `x++` loses updates.

## mutex
What does a mutex guarantee?
---
Only one thread at a time holds it, between `pthread_mutex_lock` and
`unlock`. The others block in lock. Unlocking also publishes the holder's
writes to the next locker.

## deadlock (medium)
What is a deadlock, and the usual way to avoid it?
---
Threads wait for each other's locks forever: A holds L1 and wants L2, B holds
L2 and wants L1. Avoid it by always taking locks in the same order.

## condvar (medium)
What is a condition variable for?
---
Sleeping until some shared state changes, instead of polling. Always used with
a mutex: `while (!cond) pthread_cond_wait(&cv, &m);`, and the changer calls
`pthread_cond_signal` or `broadcast`.

## spurious (medium)
Why is `pthread_cond_wait` always in a while loop?
---
It can wake without a signal (spurious wakeup), or another thread may have
consumed the state first. Recheck the condition every time.

## thread-safe
What does "thread-safe" mean for a function?
---
It can be called from several threads at once. `strtok`, `localtime`, `rand`,
`strerror` are not (hidden static state); their `_r` versions are.

## atomic (medium)
When is an atomic better than a mutex?
---
For a single counter or flag: `atomic_fetch_add` updates it in one indivisible
CPU instruction, without blocking. For several variables updated together, use
a mutex.

## rwlock (hard)
What is a read-write lock?
---
`pthread_rwlock_t`: many readers at once, or one writer alone. Worth it when
reads are frequent and long, writes rare.

## tls (hard)
What is thread-local storage?
---
A variable with one copy per thread: `_Thread_local` (C11) or `__thread`.
`errno` is one, so threads don't overwrite each other's.

## tsan
How do you find data races?
---
Build with `-fsanitize=thread -g` (gcc, clang) and run: ThreadSanitizer reports
each race with both stacks. Helgrind (`valgrind --tool=helgrind`) works without
rebuilding, slower.
