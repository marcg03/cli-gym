# Answer: Read a raw commit object

```sh
git cat-file -p HEAD > out.txt
```

- Everything is an object: blob (file), tree (folder), commit, tag. `-t` prints
  the type, `-p` pretty-prints it. A commit is a tree, parents, author,
  committer and message.

**Remember:** `git cat-file -t / -p`.
