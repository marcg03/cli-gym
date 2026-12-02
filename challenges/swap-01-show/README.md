# Answer: Show the swap in use

```sh
swapon --show     # NAME TYPE SIZE USED PRIO
free -h           # the Swap: line, totals only
cat /proc/swaps
```

- Swap is disk space the kernel moves idle memory to. Formatted (`mkswap`) is not
  enough: it is used only once `swapon` turns it on.

**Remember:** `swapon --show`.
