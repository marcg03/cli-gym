# Answer: List branches with what they track

```sh
git branch -vv > out.txt
```

- `-v` shows the tip and subject; the second `v` adds the upstream.
- `-a` adds remote-tracking branches, `-r` lists only those.
- `git branch -u origin/x` (`--set-upstream-to`) sets the upstream of the
  current branch; `--unset-upstream` removes it.

**Remember:** `git branch -vv`: each branch with its tip, `[upstream: ahead N, behind M]` and subject.
