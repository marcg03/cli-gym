# Process memory

## virtual
What is virtual memory?
---
Each process sees its own address space; the kernel maps its pages to RAM
(or swap, or files) through page tables. Two processes can use the same
address for different data.

## rss-vsz
RSS vs VSZ?
---
VSZ: all the address space mapped, used or not. RSS: the part in RAM now.
A process can have a huge VSZ and a small RSS.

## pss (medium)
What is PSS?
---
Proportional set size: RSS with each shared page divided among the processes
sharing it. Sums correctly across processes; `smaps_rollup` shows it.

## layout (medium)
What are a process's main memory areas?
---
Code and data of the program and each library, the heap (`brk`, grows up),
mmapped areas, the stack (grows down), and the vdso (kernel code for fast
calls like `gettimeofday`).

## mmap
What does `mmap()` do?
---
Maps a file or anonymous memory into the address space. File pages load on
first access; `MAP_SHARED` writes go back to the file, `MAP_PRIVATE` ones are
copy on write. malloc uses it for big blocks.

## page-fault (medium)
Minor vs major page fault?
---
Minor: the page is in RAM already (cache, or a fresh zero page) and only gets
mapped. Major: it must be read from disk (file or swap), which is slow.

## overcommit (hard)
Why can malloc succeed and the program still die later?
---
Linux overcommits: memory is only reserved when first touched. If RAM and swap
run out then, the OOM killer ends a process. `vm.overcommit_memory` sets the
policy.
