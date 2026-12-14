# Answer: Start a session in the background

```sh
tmux new -d -s work         # new-session; attach later with: tmux a -t work
```

- `-d` detached, `-s` name. `tmux ls` lists sessions; `tmux has -t work` tests
  one in scripts.
- `-t` on new-session is not a name: it joins the session group of the target
  (shared windows). With no session `work`, tmux makes a group `work` and a
  session `work-0`. Targets match a unique name prefix, so `tmux a -t work`
  still finds `work-0`; `-t '=work'` matches the exact name only. All of this
  is the tmux server, userspace.

**Remember:** `tmux new -d -s name`, `tmux a -t name`.
