# Answer: List processes oldest PID first in top and keep it

Type `N`, `R`, `W`, `q`: 4 keys.

- `N` sorts by PID, high to low like every sort; `R` reverses the order.
- Lowest PIDs are the oldest processes (PID 1 first), until PIDs wrap at
  `/proc/sys/kernel/pid_max`.

**Remember:** `R` reverses any sort.
