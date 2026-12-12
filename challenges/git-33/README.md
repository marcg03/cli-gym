# Answer: List branches already merged

```sh
git branch --merged main > out.txt
```

- Merged branches are safe to delete with `git branch -d`. `--no-merged` lists
  the others; deleting those needs `-D`.

**Remember:** `git branch --merged`.
