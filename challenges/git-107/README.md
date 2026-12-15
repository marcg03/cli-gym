# Answer: Draw the history of every branch

```sh
git log --graph --oneline --all > out.txt
```

- `--all` takes every ref (branches, tags, remotes) as a starting point,
  not just HEAD. `--graph` draws the lines on the left. `--decorate` (on by
  default for terminals) adds branch and tag names; `--simplify-by-decoration`
  keeps only labeled commits.
- Common alias: `git config --global alias.lg 'log --graph --oneline --all'`.

**Remember:** `git log --graph --oneline --all` draws all branches as a text graph.
