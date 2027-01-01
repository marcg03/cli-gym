# Answer: Search the files of every commit in a range

```sh
git grep -n staging.db $(git rev-list v1.0..v1.1) > out.txt
```

- `git grep` searches the files as they are in each commit you name, or the
  tracked files of the working folder if you name none.
- It takes commits, not ranges: `git grep staging.db v1.0..v1.1` fails.
  `git rev-list` turns the range into a list of commits, newest first.
- The same line shows up once for every commit that contains it. To find only
  the commits that added or removed it, use `git log -G staging.db v1.0..v1.1`.
- For a very long range: `git rev-list v1.0..v1.1 | xargs git grep -n staging.db`.

**Remember:** `git grep -n pattern $(git rev-list A..B)`.
