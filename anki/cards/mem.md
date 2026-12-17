## load-path (medium)
`mov rax, [rbx]`: how does the value get from RAM into `rax`?
---
1. The address in `rbx` is virtual. The MMU looks it up in the TLB; on a
   miss it walks the page tables in hardware (x86). No valid mapping: a
   page fault, and the kernel takes over (maps the page, or sends
   SIGSEGV).
2. With the physical address, the core checks L1d, then L2, then L3 (shared
   by the cores); on a miss everywhere, the memory controller (on the CPU
   die) reads DRAM.
3. The whole 64-byte cache line comes back and is kept in the caches; the
   load unit picks the 8 bytes out of it into the register.
Hardware does all of it; the kernel only builds the page tables and handles
faults. On x86 most instructions can take a memory operand, so there is no
separate "read RAM" instruction; instructions themselves are fetched the
same way through L1i, at `rip`.

## cache-line (medium)
What is a cache line, and why does it matter to code?
---
The unit caches move: 64 bytes on x86-64 and most ARM
(`getconf LEVEL1_DCACHE_LINESIZE`). Reading one byte fetches its whole
line, so the neighbours are then nearly free: arrays walked in order are
fast, pointer chasing and random access are slow. Rough cost per access:
L1 ~1 ns (4-5 cycles), L2 a few ns, L3 ~10-20 ns, DRAM ~80-100 ns.

## endianness-where (medium)
Where does little-endian actually happen?
---
In the load and store units: memory is a row of bytes, and a load of 4 or 8
bytes puts the byte at the lowest address in the register's least
significant position (x86, most ARM). Caches and RAM only hold bytes in
address order, which is what `xxd` shows. Byte order matters only when
something reads a multi-byte value from bytes: a load, a file format, a
network protocol (big-endian "network order", `htonl`).

## false-sharing (hard, react)
Two threads each increment their own counter, yet it's slower than one
thread. The counters are adjacent fields of a struct. Why?
---
False sharing: both counters sit in the same 64-byte cache line. A core
needs the line exclusively to write it (cache coherence, MESI), so each write
on one core invalidates the other core's copy and the line bounces between
them. Pad or align each counter to its own line (`alignas(64)` in C11/C++,
`__attribute__((aligned(64)))`), or keep per-thread counts in locals and add
them up at the end. `perf c2c` finds the shared lines. Hardware, not
kernel.
