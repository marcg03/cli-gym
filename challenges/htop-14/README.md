# Answer: Hide program threads in htop

Type `H`, `q`: 2 keys.

- By default htop lists every thread of a program as its own row (in
  another color), each with the whole process's VIRT and RES: threads share
  memory. `H` hides them; the `pool` process then shows once.
- `top` is the other way round: one row per process until you press `H`.

**Remember:** `H` hides user threads (htop).
