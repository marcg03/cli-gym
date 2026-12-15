# Answer: Show what each process was started with

```sh
top -b -n 1 -c > out.txt
```

- `-c` flips the COMMAND column between the name (`indexer`) and the full
  command line (`/tmp/zoo/indexer -c ...`); in interactive top, `c`.
- The name is the kernel's `comm` (15 characters, from the program file);
  the command line is the process's argv, from `/proc/PID/cmdline`.
- `-c` reverses the remembered setting: with `c` saved in your toprc, `-c`
  turns it off.
- In a file or pipe the lines stop at 80 columns and long commands end in `+`.

**Remember:** `top -c`; `c` inside top.
