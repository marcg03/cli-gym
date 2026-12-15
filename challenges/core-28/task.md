`label` died with SIGSEGV and left `core`. Find out whether the address it
touched was not mapped at all or was mapped but not allowed for that access,
and save the kernel's name for that reason (like `SEGV_XXXXX`) to `out.txt`.
