# Answer: Get rid of a zombie process

```sh
ps -eo pid,ppid,stat,cmd | awk '$3 ~ /^Z/'    # the zombie and its parent's PID
kill <parent PID>
```

- A zombie is a process that has exited, but whose parent hasn't read its exit
  status yet. It uses no memory or CPU, only a PID.
- You can't kill a zombie: it is already dead. Kill or restart the parent, and
  PID 1 adopts the zombie and reaps it.
- A few zombies are harmless. Thousands mean a buggy parent, and can use up PIDs.

**Remember:** state `Z`: find the PPID, deal with the parent.
