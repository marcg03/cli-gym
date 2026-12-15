# Answer: Find who leaves a dead process behind

```sh
top -b -n 1 -o PID | awk '$8 == "Z"'          # the zombie: S column Z
ps -o ppid= -p ZOMBIE_PID > out.txt
```

- A zombie (`Z`, `<defunct>`) has exited, and the kernel keeps its entry
  until the parent reads its exit status with `wait()`. Nothing can kill it:
  it is already dead. The parent is the one to fix.
- In top: `f` and add `PPID`, or filter with `o` then `S=Z`.
- If the parent dies, its children go to PID 1 (or a subreaper), which reaps
  them.

**Remember:** zombie: look at its parent (PPID).
