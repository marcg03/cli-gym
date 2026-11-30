# Answer: A blocked .envrc

```sh
direnv allow proj
```

- An `.envrc` is a shell script that runs when you enter the folder, so direnv
  runs it only after you allow that exact content. Any edit blocks it again;
  `direnv deny` blocks it on purpose.
- Allowed files are remembered by path and content hash in `~/.local/share/direnv/allow`.

**Remember:** read it, then `direnv allow`.
