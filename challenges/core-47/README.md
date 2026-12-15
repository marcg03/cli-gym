# Answer: Tell which field a NULL pointer crash read

```sh
gdb ./orders core      # p $_siginfo._sifields._sigfault.si_addr   ->  0x20
# the offset of a field through a NULL pointer: build the header with -g
echo '#include "orders.h"
struct customer c; struct product p; struct order o;' > t.c && gcc -g -c t.c
gdb -batch -ex 'ptype/o struct customer' -ex 'ptype/o struct product' t.o
```

- The kernel reports the faulting address in `si_addr`. A tiny one (0x20,
  0x48) is almost never a wild pointer: it is NULL plus the offset of the
  field being read, `&((struct x *)0)->field`.
- Only the struct whose field sits at that offset can be the one: here
  `struct customer` has `credit` at 32 (0x20), the other structs have nothing
  there or nothing the code reads.
- `ptype/o struct x` (gdb), `pahole` (dwarves) or `offsetof()` in a scratch C
  file give the offsets; padding makes guessing by hand error-prone (`tier` at
  28, then 4 bytes of padding before the `long`).

**Remember:** Fault address small = NULL pointer + field offset; `ptype/o` shows offsets.
