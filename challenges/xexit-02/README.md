# Answer: Get every exit status of a pipeline

```sh
./gen | grep ok | sort
echo "${PIPESTATUS[@]}" > status.txt
```

- `$?` after a pipeline is the last command's status only. bash keeps all of
  them in the `PIPESTATUS` array (zsh: `pipestatus`, lowercase), overwritten by
  the next command, so read it right away.
- `set -o pipefail` makes `$?` the last non-zero status in the pipeline.

**Remember:** `${PIPESTATUS[@]}` holds each status of the last pipeline (zsh: `$pipestatus`).
