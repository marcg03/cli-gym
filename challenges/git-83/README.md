# Answer: Cut old history off

```sh
git replace --graft <commit>
```

- `replace` makes git read one object in place of another. `--graft C` replaces
  C with a copy that has the listed parents (none here). `git replace -d`
  undoes it; `--no-replace-objects` ignores them.

**Remember:** `git replace --graft commit [parents]`.
