# Answer: Stop trusting an .envrc

```sh
direnv block proj
```

- `block` (aliases `deny`, `revoke`, `disallow`) takes back an allow; the
  next `cd` says `.envrc is blocked` until you `direnv allow` again.
- Allows are stored by path and content hash under
  `~/.local/share/direnv/allow`, blocks under `.../deny`. `direnv prune`
  drops entries for files that no longer exist.

**Remember:** `direnv block`.
