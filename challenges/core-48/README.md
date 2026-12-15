# Answer: Find the second free of a double free

```sh
gdb ./session core     # bt: abort, __libc_message, _int_free..., then session's frames
```

- glibc (userspace) checks its heap in `malloc`/`free`; on corruption it
  prints a message and calls `abort()`, so the signal is SIGABRT, not SIGSEGV.
  The kernel only delivers the signal `abort` raises.
- The core shows where the second `free` happened. The first one is gone from
  the stack: find it with `valgrind` (`Invalid free()` shows both stacks), ASan
  (`-fsanitize=address`: `attempting double-free`, with the first free's
  stack), or by reading who else frees that pointer.
- Freeing and then setting the pointer to NULL makes a second `free(NULL)`
  harmless.

**Remember:** glibc's heap checks abort inside `free`: the first frame below them is the second free.
