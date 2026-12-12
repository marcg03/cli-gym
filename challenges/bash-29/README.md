# Answer: Catch a failure hidden by local

```sh
local data
data=$(cat /nonexistent/config 2>/dev/null)
if [ $? -ne 0 ]; then ...
```

- `local x=$(cmd)` returns the status of `local`, always 0, hiding `cmd`'s
  failure (same for `export` and `declare`). Declare first, assign on its own
  line.

**Remember:** `local x=$(cmd)` hides cmd's status.
