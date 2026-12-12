# Answer: Resume a paused job in the background

```sh
sleep 800      # then Ctrl-Z
bg
```

- `bg` resumes a stopped job in the background, as if you had started it with
  `&`. `bg %2` picks job 2.
- The classic use: you forgot the `&` on a long command.

**Remember:** Ctrl-Z, then `bg`.
