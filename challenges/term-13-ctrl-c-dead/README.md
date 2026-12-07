# Answer: Ctrl-C does nothing

```sh
stty -a | grep intr      # intr = <undef>
stty intr ^C            # or: stty sane
```

- Ctrl-C is not wired to SIGINT in the program or the shell: the tty's line
  discipline sends SIGINT when it sees the `intr` character, here undefined.
- The other way to lose it is `-isig`, which disables all signal keys.

**Remember:** Ctrl-C dead: `stty -a`, look at intr and isig.
