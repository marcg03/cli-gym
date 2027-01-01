# Answer: Fix a pipeline that is only half limited

```sh
systemd-run --scope -p MemoryMax=200M sh -c './dump.sh | ./pack.sh'
```

- Your shell splits the line at `|` first. So `systemd-run ... ./dump.sh` is one side of the
  pipe, and `pack.sh` runs without any limit.
- Inside `sh -c '...'` the pipe is made by a shell that is already in the scope, and
  everything it starts is too.
- The same goes for `&&` and `;`.

**Remember:** to limit a whole pipeline, wrap it in `sh -c '...'`.
