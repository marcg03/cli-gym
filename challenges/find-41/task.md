This command should list the files under `repo`, leaving out everything in `.git`:

```sh
find repo -name .git -prune -o -type f
```

It also prints `repo/.git` itself. Fix it and save the right list to `out.txt`.
