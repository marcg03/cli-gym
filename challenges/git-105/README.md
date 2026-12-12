# Answer: Make git remember conflict resolutions

```sh
git config rerere.enabled true
```

- rerere (reuse recorded resolution) saves how you resolved each conflict and
  replays it when the same conflict comes back: repeated rebases, test merges.
  `git rerere diff` shows what it recorded.

**Remember:** `rerere.enabled true`.
