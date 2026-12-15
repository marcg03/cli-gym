# Answer: Run a command on every host in a list

```sh
while read -r h; do
  echo "$h $(ssh -n ops@"$h" whoami)"
done < hosts.txt > out.txt
```

- ssh forwards its stdin to the remote command, so the first ssh swallows
  the remaining lines of `hosts.txt`, and the loop ends after one host.
- `-n` gives ssh `/dev/null` as stdin (same as `< /dev/null`). `-f` implies it.
- The same trap catches anything that reads stdin in a loop: `ffmpeg`,
  `docker exec -i`, `read` in a called script.

**Remember:** ssh reads stdin; in a `while read` loop it eats the rest of the list. `ssh -n` stops that.
