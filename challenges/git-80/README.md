# Answer: Apply emailed patches as commits

```sh
git am patches/*.patch
```

- `am` (apply mailbox) makes one commit per patch with the original author and
  message. On a conflict: fix, `git am --continue`, or `--abort`.

**Remember:** `git am *.patch`.
