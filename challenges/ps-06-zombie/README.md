# Answer: Find who leaves a zombie

```sh
ps -eo stat=,ppid= | awk '$1 ~ /^Z/ {print $2; exit}' > out.txt
ps -eo pid,ppid,stat,comm | awk '$3 ~ /Z/'
```

- A zombie (`Z`) has exited but its parent hasn't read its status with `wait`.
  It can't be killed; fix or kill the parent, then init reaps it.
- `stat` letters: `R` running, `S` sleeping, `D` waiting on disk, `T` stopped.

**Remember:** zombie = `Z`; deal with its parent.
