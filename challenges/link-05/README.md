# Answer: Fix a global that reads as nonsense

```c
extern int level;       /* level.h */
#include "level.h"      /* in main.c, instead of its own extern line */
#include "level.h"      /* in level.c too, above  int level = 3; */
```

- `main.c` promised a `float`, `level.c` defines an `int`. The linker matches
  the name only, so it joined them, and `main` read the bits of the int 3 as a
  float: about `4.2e-45`.
- The compiler could have objected, but it never saw both lines in one file.
  Including the header in the file that *defines* the variable is what makes it
  compare them: `conflicting types for 'level'`.
- `-Wall -Wextra` stay silent. Link-time optimization sees all files at once:
  `gcc -flto` warns with `-Wlto-type-mismatch`.

**Remember:** Never write `extern` in a `.c` file: put it in a header that the defining file includes too.
