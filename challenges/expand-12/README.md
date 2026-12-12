# Answer: Cut the start off a value

```sh
path=/var/log/nginx/access.log
echo "${path##*/}" > out.txt
```

- `${var#pattern}` removes the shortest match from the start, `${var##pattern}`
  the longest. `*/` with `##` eats up to the last slash.
- `${path%/*}` gives the folder, `/var/log/nginx`: like basename and dirname,
  without running a command.

**Remember:** `${var##*/}` is the file name.
