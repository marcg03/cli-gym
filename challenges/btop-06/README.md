# Answer: Show each process's CPU share per core in btop

Type `c`, `q`: 2 keys.

- By default btop's Cpu% is a share of all CPUs together, so a process busy
  on one core of 4 shows 25%. With `c`, it is a share of one core: 100%,
  like top and htop (which show up to N x 100% for N threads).

**Remember:** `c` per core (btop); top's %CPU is per core already.
