# Answer: Make a loop visit every host

```sh
while read -r host <&3; do     # read the list from fd 3
  ./check-host "$host"         # stdin is untouched: still the script's
done 3< hosts.txt              # open hosts.txt as fd 3 for the loop
./scan.sh > report.txt
```

- `done < hosts.txt` makes the file the stdin of the whole loop, body included.
  The first `check-host` (like `ssh`) reads stdin to the end, so `read` then
  sees end of file.
- `3< file` opens the file as fd 3; `<&3` makes `read`'s stdin a copy of fd 3
  (`dup2(3, 0)`, done by the shell, userspace). The body keeps the real stdin.
- bash also has `read -u 3`. Other fixes, `ssh -n` or `< /dev/null` on the body,
  take stdin away from the body instead.

**Remember:** loop over a list on fd 3 when the body reads stdin.
