# Answer: Pass a variable to programs

```sh
export GREETING=hello
./show.sh > out.txt
```

- A plain `GREETING=hello` stays in the current shell. `export` puts it in the
  environment, which every program started afterwards gets a copy of.
- `GREETING=hello ./show.sh` sets it for that one command only: the next program
  doesn't see it.
- `env` lists the environment. A child can't change its parent's variables.

**Remember:** `export VAR=value` for programs to see it.
