# Answer: Show kernel threads in htop

Type `K`, `q`: 2 keys.

- Kernel threads (`kthreadd`, `kworker/...`) run only kernel code: no
  program, no user memory, VIRT and RES 0. htop hides them by default; `K`
  toggles. top and `ps -e` show them in brackets, `[kworker/0:1]`.
- In this sandbox there are none to see: it has its own PID namespace.

**Remember:** `K` kernel threads.
