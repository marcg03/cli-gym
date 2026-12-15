# btop

## boxes
What are btop's boxes, and how do you show or hide them?
---
`1` CPU, `2` memory (with disks), `3` network, `4` processes, `5` GPU: each
digit toggles its box. `d` toggles the disks part of the memory box.

## menu
How do you get btop's menu, options and help?
---
Esc or `m` opens the main menu, `o` or F2 the options, `h`, `?` or F1 the
key help. `q` or Ctrl-C quits.

## select
How do you pick a process in btop?
---
Nothing is selected at first: Up/Down (or a click) selects, PgUp/PgDn and
Home/End jump. Enter opens the selected process's details; `F` follows it
as the list reorders.

## signals
Which btop keys signal the selected process?
---
`t` SIGTERM, `k` SIGKILL (no chance to clean up), `s` a menu of any signal.
Each asks to confirm. `N` sets its nice value.

## filter
How do you filter btop's process list?
---
`f` or `/`, then text: it matches the program name, command line or PID.
Start with `!` for a regular expression. Enter keeps it, Delete clears it.

## sort
How do you change btop's sort order?
---
Left and Right step through pid, name, command, threads, user, memory, cpu
direct, cpu lazy. `r` reverses. The current one shows in the process box's
title.

## cpu-lazy (medium)
btop's sort `cpu lazy` vs `cpu direct`?
---
`cpu direct` sorts by the CPU use of the last update. `cpu lazy` (the
default) smooths it over time, so a process that spikes briefly doesn't
jump to the top and back.

## tree
How do you see btop's processes as a tree?
---
`e` toggles the tree. Space, `+` or `-` fold the selected branch; `E` folds
or unfolds them all.

## memb
What is btop's MemB column?
---
The resident set size (RSS), read from `/proc/PID/stat`: top's RES. `%`
toggles it to Mem%, a share of total RAM.

## per-core (medium, react)
A busy single-threaded process shows 100% in top but 25% in btop on a 4-CPU
machine. Why?
---
btop's Cpu% is a share of all CPUs together; top's is a share of one CPU.
`c` in btop (`proc_per_core`) switches to per-core.

## mem-box (medium)
What do Used, Available, Cached and Free mean in btop's memory box?
---
From `/proc/meminfo`: Used is total minus available, Available the
kernel's estimate of what programs can still get (MemAvailable), Cached
the page cache, Free the RAM nobody uses at all.

## conf
Where does btop keep its settings, and when are they written?
---
`~/.config/btop/btop.conf`, written when btop quits (`save_config_on_exit`,
on by default). Ctrl-R reloads it from disk; `btop --default-config` prints
a fresh one.

## saved-update (medium, react)
You ran `btop -u 500` once. Now plain `btop` updates twice a second. Why?
---
btop saves its settings on quit, and the update rate from `-u` goes in
with them (`update_ms = 500`). Set it back with `+`, in options, or in
`btop.conf`.

## update
How do you change how often btop updates?
---
`+` and `-` add or remove 100 ms (1000 ms if pressed in quick succession);
`-u MS` sets it at start. The default is 2000 ms, shown at the top right.

## presets
What are btop's presets?
---
Saved layouts of boxes and graph styles. `p` cycles forward, Shift-P back,
`-p N` starts with preset N (0 is always all boxes with default settings;
the others come from `presets` in btop.conf).

## color-flags
What do btop's `-t` and `-l` do?
---
`-t` / `--tty`: tty mode, 16 colors and simple graph symbols, for the Linux
console (picked by itself there; `--no-tty` forces it off). `-l` /
`--low-color`: 256 colors instead of truecolor.

## pause
How do you freeze btop's process list to read it?
---
`u` pauses the process list (the rest keeps updating); `u` again resumes.
