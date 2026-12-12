# Answer: Measure each folder one level down

```sh
du -h -d 1 logs > out.txt
```

- `-d 1` (`--max-depth=1`) stops one level down. Pipe into `sort -h` to get the
  biggest last.

**Remember:** `du -h -d 1 folder | sort -h`.
