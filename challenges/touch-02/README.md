# Answer: Copy a timestamp from another file

```sh
touch -r build.stamp build.out
```

- `-r` (`--reference`) copies times; `-d` takes a date string, `-t` a
  `[[CC]YY]MMDDhhmm[.ss]` stamp. `-m` / `-a` change only one of the two
  times, `-c` doesn't create missing files, `-h` touches a symlink itself.

**Remember:** `touch -r FILE`: use FILE's times.
