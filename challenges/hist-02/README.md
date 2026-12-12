# Answer: Reuse the last argument

```sh
mkdir -p projects/site/assets
cd !$
touch logo.svg
```

- `!$` expands to the last word of the previous command.
- **Alt-.** (or Esc then .) types it in for you, and pressing it again goes
  further back.
- `mkdir -p` creates the missing parents and doesn't complain if it exists.

**Remember:** `!$` (or Alt-.) is the last argument.
