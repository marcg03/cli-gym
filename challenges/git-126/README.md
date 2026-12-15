# Answer: Point a remote at a new address

```sh
git remote set-url origin /tmp/new-server.git
```

- `git remote -v` lists remotes with their fetch and push URLs; `set-url
  --push` sets a different push URL. `git remote rename` and `remove` do
  the rest.
- It only edits `.git/config` (`remote.origin.url`).

**Remember:** `git remote set-url NAME URL` changes a remote's address.
