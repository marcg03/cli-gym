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
VSZ: all the address space mapped, used or not. RSS (resident set size):
the part in physical RAM now. A process can have a huge VSZ and a small RSS.

## pss (medium)
What is PSS?
---
Proportional set size: RSS with each shared page divided among the processes
sharing it. Sums correctly across processes; `smaps_rollup` shows it.

## rss-where
Where do you read a process's RSS and VSZ, and in what unit?
---
`ps -o rss,vsz` (top: RES, VIRT) or `VmRSS`, `VmSize` in
`/proc/PID/status`. All in KiB. The kernel keeps the counts; ps and top only
read them from /proc.

## size-units (medium, react)
ps shows RSS 3624, VSZ 4744, SZ 1186; `/proc/PID/statm` starts `1186 906`. Units?
---
RSS and VSZ are KiB (as are `Vm*` lines in `/proc/PID/status`). SZ and
`statm` are pages: with 4 KiB pages (`getconf PAGESIZE`), 1186 x 4 = 4744 =
VSZ and 906 x 4 = 3624 = RSS. Never bytes.

## rss-vs-bss (medium)
RSS vs bss?
---
Unrelated despite the names. RSS (resident set size) is a measurement of a
running process: its pages in RAM now, counted by the kernel (`VmRSS`, ps,
top). bss is a section of an ELF file: zero-initialized globals, with a size
(`size`) but no bytes on disk. A bss array counts in VSZ at once, in RSS only
when touched.

## bss-rss (medium, react)
A program has a 512 MiB `static char big[512<<20];`. What do VSZ and RSS
show at start, and after it writes 128 MiB of it?
---
At start VSZ is about 515 MiB but RSS only about 1.8 MiB: the bss is mapped
zero-filled, and the kernel gives it RAM page by page on first write (page
fault). After writing 128 MiB, RSS is about 130 MiB.

## rss-parts (medium)
What three parts make up VmRSS in `/proc/PID/status`?
---
`RssAnon` (heap, stack, private anonymous), `RssFile` (mapped files: the
program, libraries) and `RssShmem` (shared memory, tmpfs). VmRSS is their sum.

## lazy-rss (medium, react)
A program mallocs 1 GiB and touches 256 MiB of it. What do VSZ and RSS show?
---
VSZ jumps by 1 GiB at the malloc; RSS grows only by the 256 MiB touched.
The kernel maps a page into RAM on its first access (page fault), not at
allocation.

## rss-sum (medium, react)
Why does adding up RSS over all processes give more than the RAM in use?
---
Shared pages (libc, the program's own code) count in full in every RSS that
maps them. Five `sleep`s: about 8.6 MiB summed RSS, 1.2 MiB summed PSS. Sum
`ps -o pss` instead.

## uss (medium)
USS vs PSS vs RSS?
---
RSS: every resident page mapped. PSS: shared pages split among their users.
USS (unique set size): only private pages, what killing the process frees.
`ps -o rss,pss,uss`; in `smaps_rollup`, USS is `Private_Clean +
Private_Dirty`.

## rss-swap (medium, react)
A process's RSS drops though it freed nothing. Why could that be?
---
The kernel swapped some of its pages out (or reclaimed file pages): RSS
counts only pages in RAM. Swapped anonymous memory shows as `VmSwap` in
`/proc/PID/status`; it comes back on next access.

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
