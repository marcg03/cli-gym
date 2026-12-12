# Answer: Find who called abort

```sh
gdb ./importer core      # then: bt, frame N of the first importer.c frame
```

- SIGABRT means the program killed itself with `abort()`: a failed `assert`,
  glibc detecting heap corruption (`free(): double free detected`), an
  uncaught C++ exception, a sanitizer. The reason is printed on stderr just
  before.
- So the top frames are libc (`__pthread_kill_implementation`, `raise`,
  `abort`, `__assert_fail`): the bug is in the first frame of your own code
  below them, here `validate_entries`.

**Remember:** SIGABRT: skip the libc frames, first frame of your code.
