# Answer: Hide a file in firejail

```sh
firejail --quiet --noprofile --blacklist=/srv/secret "$@"
```

- `--blacklist=PATH` mounts an empty, unreadable node over the path (globs
  work: `--blacklist=~/.ssh`). Profiles are mostly lists of these.

**Remember:** `--blacklist=PATH`.
