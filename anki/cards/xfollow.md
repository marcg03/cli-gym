# "Follow" across tools

## meanings
"Follow" in tail, journalctl, git, find, cp, readlink, curl?
---
Keep reading new output: `tail -f`, `journalctl -f`, `less +F`, `docker
logs -f`. Keep tracking a renamed file: `git log --follow`. Follow symbolic
links: `find -L`, `cp -L`, `ls -L`, `readlink -f`, `rsync -L`. Follow HTTP
redirects: `curl -L`. Same word, four ideas.

## tail-f-F (medium, react)
A log is rotated and `tail -f` stops showing anything. Why?
---
`-f` follows the open file (the descriptor): after rotation it watches the old,
renamed file. `-F` (`--follow=name --retry`) follows the *name* and reopens
the new file. journalctl has no such problem.

## git-follow (medium)
Limits of `git log --follow`?
---
One path only, and it guesses renames by similarity (`-M`). `git log -- old new`
names both paths instead. `git blame` follows lines across renames on its own;
`-C` finds lines moved from other files.

## follow-pid (hard)
Stop `tail -f` when a process exits?
---
`tail -f --pid=PID file` exits after PID ends. `journalctl -f` has no such
option: `timeout`, or `journalctl -f _PID=...` only filters.
