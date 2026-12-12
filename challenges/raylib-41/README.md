# Answer: Transform with rlgl

```c
#include "rlgl.h"
...
rlPushMatrix();
rlTranslatef(200, 150, 0);
rlRotatef(30, 0, 0, 1);   // degrees, around z
DrawRectangle(-50, -50, 100, 100, RED);
rlPopMatrix();
```

- rlgl is raylib's OpenGL layer, with an old-style matrix stack: calls
  apply in reverse order to the vertices (rotate first, then translate).
- `rlRotatef` takes degrees and an axis; z is the screen's axis.
- Always pair `rlPushMatrix` with `rlPopMatrix`.

**Remember:** `rlPushMatrix(); rlTranslatef(...); rlRotatef(deg, 0, 0, 1); draw; rlPopMatrix();`
