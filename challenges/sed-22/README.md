# Answer: Change only the first matching line

```sh
sed '0,/^port=/s//#port=/' app.conf > out.txt
```

- A range `1,/re/` starts at line 1 and looks for the end from line 2 on, so
  when line 1 matches, it runs on to the second match. `0,/re/` can end on
  line 1 itself.
- `s//.../` with an empty regex reuses the last regex used (`^port=`).

**Remember:** `0,/re/`: from the start to the first match (GNU).
