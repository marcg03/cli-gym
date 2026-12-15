# htop

## selection
How do you move around htop's process list?
---
A selection bar: Up/Down (or Alt-k/Alt-j), PgUp/PgDn, Home/End. Typing
digits jumps to that PID. Left/Right scroll sideways. Signals and nice
apply to the selected process (or to the tagged ones).

## fkeys
What do htop's F1 to F10 do?
---
F1 help, F2 setup, F3 search, F4 filter, F5 tree, F6 sort by, F7 nice -1,
F8 nice +1, F9 kill (signal menu), F10 quit. The bottom bar lists them.

## fkey-letters
Which letters do the same as htop's F-keys?
---
`h` or `?` help, `S` setup, `/` search, `\` filter, `t` tree, `<` `>` sort
by, `]` nice -1, `[` nice +1, `k` kill, `q` quit. Handy when the terminal
eats F-keys.

## search-filter (medium)
htop's search (F3, `/`) vs filter (F4, `\`)?
---
Search moves the selection to the next matching command line and keeps all
rows; F3 again finds the next. Filter hides every row that doesn't match,
until you clear it (F4 then Esc). Both are case-insensitive fixed strings.

## tags
How do you act on several processes at once in htop?
---
Space tags the selected process (and moves down), `c` tags it with all its
children, `U` untags all. `k`, nice keys and the like then apply to every
tagged process.

## follow
What does `F` (Shift-F) do in htop?
---
Follow: the selection stays on the same process while sorting moves it
around the list. Press `F` again (or a movement key, if sticky follow is
off) to stop.

## inspect (medium)
Which htop keys show more about the selected process?
---
`l` its open files (runs lsof), `s` its system calls (attaches strace), `w`
its full command line wrapped, `x` its file locks, `e` its environment.
`a` sets which CPUs it may run on (affinity).

## toggles
What do `K`, `H`, `p`, `Z` and `u` do in htop?
---
`K` show or hide kernel threads, `H` hide or show threads of programs, `p`
full program paths or names, `Z` pause updates, `u` pick a user to show
only their processes.

## header
In htop's header, what does `Tasks: 20, 74 thr, 77 kthr; 3 running` say?
---
20 processes, 74 threads of programs (besides their main threads), 77 kernel
threads, and 3 tasks running now (shown at most one per CPU).

## cpu-colors (medium)
What do the colors in htop's CPU bars mean (default scheme)?
---
Blue: low priority (nice > 0). Green: normal user time. Red: kernel time.
With detailed CPU time on (F2): yellow irq, magenta soft-irq, cyan steal and
guest, gray io-wait.

## mem-colors (medium)
What do the colors in htop's Mem bar mean?
---
Green used, magenta shared (tmpfs, shared memory), blue buffers, yellow
cache. The number is used over total. Cache and buffers are given back on
demand.

## mem-used (medium, react)
htop's Mem bar shows 236M used, `free -m` says 528. Why?
---
htop counts used as total minus free, buffers and cache (with shared memory
moved out of cache); procps 4's top and free count total minus
MemAvailable. Same `/proc/meminfo`, different arithmetic.

## columns
What are htop's default columns?
---
PID, USER, PRI (kernel priority), NI (nice), VIRT, RES, PRIV, S (state),
CPU%, MEM%, TIME+, Command. VIRT and RES are ps's VSZ and RSS, shown in
K, M, G (powers of 1024).

## priv (medium)
What is htop's PRIV column?
---
Private memory: RES minus the shared part (SHR), so roughly what the
process holds alone. htop 3.5 shows it by default where older ones showed
SHR; F2 then Screens adds SHR (M_SHARE) back.

## threads-rows (medium, react)
htop lists `pool` five times, each with the same 9 MB RES. Is it using
45 MB?
---
No: those are the threads of one process, listed by default (in another
color). Threads share one address space, so each row shows the whole
process's memory. `H` hides them.

## red-name (medium, react)
In htop a program's name shows in red, or in yellow. What does it mean?
---
Red: its executable was replaced or deleted since it started (after an
upgrade). Yellow: one of its libraries was. The process still runs the old
code until it is restarted. htop reads it from `/proc/PID/exe` and
`/proc/PID/maps`.

## htoprc
Where does htop save its settings, and when?
---
`~/.config/htop/htoprc`, written every time htop quits normally (F10, `q`).
F2 setup changes, sort, tree and toggles all stay.

## saved-flags (medium, react)
Which htop command-line options are saved to htoprc on quit?
---
`-t` tree, `-s` sort, `-d` delay, `-H` highlight changes, `-M` no mouse:
later runs keep them. `-p`, `-u`, `-F`, `-C`, `--readonly` and the like are
not saved.

## setup
What can htop's setup (F2) change?
---
Display options (tree, threads, paths, highlighting), header layout and
meters, screens (tabs and their columns), and colors. Tab switches between
the screen tabs (Main, I/O).

## look-flags
What do htop's `-C`, `-M` and `-U` do?
---
`-C` monochrome colors, `-M` no mouse (so the terminal can select text), `-U`
plain ASCII instead of Unicode for bars and the tree.

## readonly-root (hard)
Why does htop run as root not keep all of root's powers?
---
By default it drops the Linux capabilities it doesn't need
(`--drop-capabilities=basic`): it keeps those for reading other processes
and sending signals. `strict` drops more, `off` none.

## user-colors (hard)
In htop, a user name in magenta, or a whole row in gray: what do they mean?
---
Magenta user: a process with elevated privileges (file capabilities or
kept capabilities after leaving root). Gray rows: processes of other users,
if "Shadow other users' processes" is on in F2.
