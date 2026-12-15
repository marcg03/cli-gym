# Answer: Undo an applied patch

```sh
patch -R app.conf < feature.patch
```

- `-R` swaps old and new in the patch, removing what it added. patch also
  notices a patch that looks already applied and offers to reverse it.
  Leftover `.orig` and `.rej` files hold the original and failed hunks.

**Remember:** `patch -R`: reverse.
