# Answer: Report only which files differ

```sh
diff -rq a b > out.txt
```

- `diff -q` (`--brief`) isn't silent: it prints `Files a/y.txt and b/y.txt
  differ`. The silent ones are `cmp -s` and `grep -q`, which only set the exit
  status.
- Other quiet flags: `git -q`, `rsync -q`, `curl -s` (`-sS` keeps errors),
  `make -s`, `systemctl -q`, `nix --quiet`. grep's `-s` hides *error messages*
  only.

**Remember:** `diff -rq` lists differing files; `cmp -s` and `grep -q` are silent.
