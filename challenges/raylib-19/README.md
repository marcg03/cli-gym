# Answer: Move toward a point

```c
#include "raymath.h"
...
pos = Vector2MoveTowards(pos, GetMousePosition(), 150 * GetFrameTime());
```

- `Vector2MoveTowards(v, target, maxDistance)` steps at most `maxDistance`
  and never overshoots, so the dot stops instead of jittering.
- By hand: `Vector2Add(pos, Vector2Scale(Vector2Normalize(Vector2Subtract(target, pos)), speed * dt))`,
  which jitters around the target.
- raymath functions take and return vectors by value: assign the result.

**Remember:** `Vector2MoveTowards(pos, target, speed * GetFrameTime())`, from `raymath.h`.
