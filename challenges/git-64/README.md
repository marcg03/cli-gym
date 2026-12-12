# Answer: Copy another repository into a folder

```sh
git subtree add --prefix=vendor/textlib /tmp/textlib.git main --squash
```

- Unlike a submodule, a subtree copies the files into your history: clones
  need nothing extra. `git subtree pull` with the same arguments updates it.

**Remember:** `git subtree add --prefix=dir URL branch --squash`.
