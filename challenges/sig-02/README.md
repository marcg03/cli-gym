# Answer: Keep a job alive after logout

```sh
nohup ./job &          # ignores SIGHUP; output goes to nohup.out
setsid ./job           # a new session, with no terminal to hang up
./job & disown         # bash won't pass on SIGHUP (not visible from outside)
```

- When a terminal closes, the kernel sends SIGHUP to its session, and the
  shell passes it on to its jobs. The default action ends them.
- POSIX: nohup, SIGHUP. `setsid` the command is util-linux; `disown` is bash.

**Remember:** `nohup cmd &` or `setsid cmd`.
