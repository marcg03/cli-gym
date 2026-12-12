# Answer: Run a command on a server

```sh
ssh ops@localhost 'echo $HOME' > out.txt      # /home/ops
ssh ops@localhost "echo $HOME"      # /root: expanded by YOUR shell first
```

- The command is a string your shell builds before ssh sends it. Single quotes
  keep `$`, `*` and `~` for the remote shell. `ssh -t` gives the command a
  terminal (for `sudo`, `top`).

**Remember:** quote remote commands with `'...'`.
