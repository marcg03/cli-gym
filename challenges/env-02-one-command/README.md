# Answer: Set a variable for one command

```sh
GREETING=hi bash show.sh > out.txt
```

- `VAR=value cmd` puts VAR in cmd's environment only. Afterwards your shell is as
  before.
- You've seen it with `LC_ALL=C sort`.

**Remember:** `VAR=value cmd` sets it for one command.
