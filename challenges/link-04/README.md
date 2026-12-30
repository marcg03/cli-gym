# Answer: Fix a global that two files both claim

```c
extern int score;    /* score.h: declaration, every file sees it */
int score;           /* score.c: definition, exactly one file has it */
```

- `#include` pastes the header into each `.c` file, so `int score;` in the
  header made both object files define their own `score`. The compiler sees one
  file at a time and is happy; the linker sees both and refuses.
- An include guard doesn't help: it stops a second paste inside one file, not
  one paste in each of two files.
- `static int score;` in the header links, but prints `score 0`: each file then
  has a private `score` of its own.
- Before gcc 10 this linked: `-fcommon` was the default and merged
  uninitialized globals of the same name into one.

**Remember:** `extern` in the header, the definition in exactly one `.c`.
