# Answer: Compute a file's object hash

```sh
git hash-object new.txt > out.txt
```

- A blob's hash depends only on its contents: the same file has the same hash in
  every repository. `-w` also stores it.

**Remember:** `git hash-object [-w] file`.
