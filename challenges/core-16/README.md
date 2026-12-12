# Answer: Recognize a stack overflow

```sh
gdb ./deep core      # then: bt 10, bt -3
```

- The backtrace is thousands of frames of `walk_up` calling itself: the
  directory chain loops back on itself, so the recursion never ends and runs
  off the end of the stack (8 MiB by default, `ulimit -s`). The kernel reports
  that as SIGSEGV, at an address just below the stack.
- The innermost frame may be anything the last call touched (here `hash_name`
  or `snprintf`): look at what repeats. `bt N` shows the innermost N frames,
  `bt -N` the outermost.

**Remember:** a huge bt of one function = stack overflow; `bt 10`, `bt -3`.
