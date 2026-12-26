# find

## time-tests
Which find tests check a file's times?
---
`-mtime` / `-mmin` modification, `-atime` / `-amin` access, `-ctime` / `-cmin`
status change: `-time` counts days, `-min` minutes.

## time-sign
What do `-mtime 3`, `-mtime -3` and `-mtime +3` mean?
---
Exactly 3, less than 3, more than 3: in whole days (24-hour periods), counted
back from now.

## mtime-rounding (medium, react)
Why does `find -mtime +1` miss a file that is 36 hours old?
---
find drops the fraction: 36 hours is 1 whole day, and `+1` needs more than 1,
so 2 days at least. Use `-mtime +0` or `-mmin +1440` for "older than a day".

## newermt
How do you find files modified after a date?
---
`-newermt 'DATE'` (in `date -d`'s grammar), `! -newermt` for before. `-newer
FILE` compares with another file.

## daystart (hard)
What does `find -daystart` change?
---
Times count from the start of today instead of now, so `-daystart -mtime 0`
is "modified today".

## expression
What are the parts of a find command line?
---
`find [-H|-L|-P] [starting points] [expression]`. The expression mixes:
- options that apply globally (`-maxdepth`, `-mindepth`, `-xdev`, `-depth`),
- tests that are true or false (`-name`, `-type`, `-size`, `-mtime`),
- actions that do something (`-print`, `-delete`, `-exec`, `-printf`),
- operators joining them (`!`, `-a`, `-o`, parentheses).

No starting point means `.`. No action at all means `-print` on every match.

## operators (medium)
What are find's operators, from tightest to loosest?
---
- `( expr )`: grouping, written `\(` `\)` so the shell leaves them alone.
- `! expr` (or `-not`): negation.
- `expr expr` (or `-a`, `-and`): both; implied between two terms.
- `expr -o expr` (or `-or`): either.
- `expr , expr`: both evaluated, the value of the second.

`-a` and `-o` short-circuit: the right side is only evaluated when needed.

## or-print (medium, react)
Why does `find . -name '*.c' -o -name '*.h' -print` list only the `.h` files?
---
`-a` binds tighter than `-o`: it reads as `-name '*.c' -o ( -name '*.h' -a
-print )`. The explicit `-print` also stops find adding its own. Group:
`\( -name '*.c' -o -name '*.h' \) -print`.

## prune-print (medium, react)
`find . -name .git -prune -o -type f` still lists `./.git`. Why?
---
With no action anywhere, find adds `-print` around the whole expression, and
`-prune` is true for `.git`, so it gets printed. Add the action to the other
branch: `-name .git -prune -o -type f -print`.

## unquoted-pattern (react)
`find . -name *.txt` fails with "paths must precede expression", or silently
finds too little. Why?
---
The shell expands `*.txt` against the current folder before find runs. Two
matches give `-name a.txt b.txt` (the error); one match searches only for
that name. Quote patterns: `-name '*.txt'`.

## name-basename (medium, react)
Why does `find . -name 'src/*.c'` find nothing?
---
`-name` matches the last part of the path (the base name) only, which never
contains a slash. Use `-path '*/src/*.c'` (or `-wholename`), which matches the
whole path as find prints it.

## name-tests
`-name` vs `-iname` vs `-path` vs `-ipath` vs `-regex`?
---
- `-name`, `-iname`: shell glob on the base name; `i` ignores case.
- `-path` (= `-wholename`), `-ipath`: glob on the whole path, where `*` also
  matches `/`.
- `-regex`, `-iregex`: a regex that must match the whole path.

## regex-flavour (hard, react)
Why does `find . -regex '.*\.(c|h)'` match nothing?
---
find's default regex type is Emacs: groups and alternation need backslashes,
`'.*\.\(c\|h\)'`. Or pick a type first: `-regextype posix-extended -regex
'.*\.(c|h)'` (also `egrep`, `posix-basic`, `grep`...).

## type-letters
What letters does `-type` take?
---
`f` regular file, `d` folder, `l` symlink, `p` named pipe, `s` socket,
`b` block device, `c` character device. A comma list matches any: `-type f,l`.
`-xtype` tests what a symlink points to (`-xtype l` = broken link).

## size-units (medium)
What units does `-size` take, and what is the default?
---
`c` bytes, `w` 2-byte words, `b` 512-byte blocks (the default with no
suffix!), `k` KiB, `M` MiB, `G` GiB. `+N` more than, `-N` less than, `N`
exactly, after rounding up to the unit.

## size-rounding (hard, react)
Why does `find -size -1M` find only empty files, and `-size 1M` a 500-byte
file?
---
find rounds each size up to whole units before comparing: 500 bytes is 1M,
and "less than 1M" means 0M, so only empty files. Use bytes or KiB for
fine limits: `-size -1048576c`.

## perm-modes (medium)
`-perm 644` vs `-perm -644` vs `-perm /644`?
---
- `644`: exactly this mode, no more, no less.
- `-644`: at least all these bits are set (extra bits allowed).
- `/644`: at least one of these bits is set.

Symbolic works too: `-perm -o+w`, `-perm /u+x,g+x`. The old `+644` for "any"
is gone.

## access-tests (medium)
`-readable`, `-writable`, `-executable` vs `-perm`?
---
They ask the kernel (access(2)) whether you, with your user, groups and
capabilities, may read, write or run the file. `-perm` only reads the mode
bits. As root, `-readable` is almost always true.

## owner-tests (medium)
How do you find files by owner, and files whose owner no longer exists?
---
- `-user alice` / `-uid 1000`, `-group staff` / `-gid 100`.
- `-nouser` / `-nogroup`: the numeric owner has no entry in the user or group
  database (left over from a deleted account).

## link-tests (medium)
`-links`, `-inum`, `-samefile`?
---
- `-links N`: number of hard links (`+1` = more than one name).
- `-inum N`: this inode number (`ls -i` shows it).
- `-samefile F`: every name for the same inode as F.

## empty
What does `-empty` match?
---
Empty regular files and empty folders. Add `-type f` or `-type d` to pick one.

## newer-tests (hard)
`-newer F` vs `-anewer F` vs `-cnewer F` vs `-newerXY`?
---
- `-newer F`: modified after F was modified.
- `-anewer F` / `-cnewer F`: accessed / status-changed after F was modified.
- `-newerXY R`: this file's time X newer than R's time Y, with X, Y in `a`
  (access), `c` (change), `m` (modify), `B` (birth, where supported), and
  `t` meaning R is a date: `-newermt '2026-03-01'`.

## ctime (medium, react)
Is `-ctime` the creation time?
---
No: status change time, set by the kernel whenever the inode changes
(contents, chmod, chown, rename, link count). Linux has a separate birth
time, which find can only use via `-newerB*` where supported.

## depth-options
`-maxdepth` vs `-mindepth`?
---
`-maxdepth N`: descend at most N levels below the starting points (`0` = the
starting points only). `-mindepth N`: ignore anything shallower (`1` skips the
starting points). Both are global: they apply wherever you write them, so put
them first.

## depth-order (medium)
What does `-depth` do, and which action turns it on?
---
Each folder's contents are processed before the folder itself (post-order).
`-delete` turns it on, so `-delete` can remove folders it just emptied. Under
`-depth`, `-prune` can't work, so find refuses `-delete` with `-prune` (unless
you write `-depth` yourself).

## xdev
What do `-xdev` (or `-mount`) and `-fstype` do?
---
`-xdev`: don't descend into other filesystems (keeps `find / ...` off `/proc`,
network and USB mounts). `-fstype ext4` tests the filesystem type; `%F` in
`-printf` prints it.

## symlink-modes (medium)
`find -P` vs `-L` vs `-H`?
---
- `-P` (default): never follow symlinks; a link is tested as a link.
- `-L`: follow every symlink (tests see the target; `-type l` only matches
  broken links).
- `-H`: follow only symlinks given as starting points.

They go before the starting points. `-follow` is the deprecated form of `-L`.

## prune
How does `-prune` skip a folder?
---
`-prune` is true and stops find descending into the current folder. Idiom:
`find . -name node_modules -prune -o -name '*.js' -print`. The `-o ... -print`
handles everything that wasn't pruned.

## prune-vs-not-path (medium, react)
`-name .git -prune -o ... -print` vs `! -path '*/.git/*'`: what differs?
---
- `-prune` never enters the folder: fast, and no errors from inside it.
- `! -path` only filters the output: find still walks through all of it
  (slow for a big `node_modules`, and "Permission denied" still shows), and
  the folder itself is still listed, since its path doesn't end in `/...`.

`! -path` does work with `-delete`; `-prune` doesn't.

## quit (medium)
What does `-quit` do?
---
Stops find at once: `find / -name core -print -quit` prints the first match
and exits. Pending `-exec ... +` batches still run.

## print-actions
`-print` vs `-print0` vs `-ls`?
---
- `-print`: the path and a newline (the default action).
- `-print0`: the path and a NUL, for `xargs -0`, safe with any name.
- `-ls`: an `ls -dils` style line (inode, blocks, mode, links, owner, size,
  date).

## file-actions (hard)
What do `-fprint`, `-fprint0`, `-fprintf` and `-fls` do?
---
The same as `-print`, `-print0`, `-printf` and `-ls`, but into a file named
as their first argument. The file is created (and truncated) even if nothing
matches, and each file is opened once, so one walk can fill several files.

## exec-forms
`-exec cmd {} \;` vs `-exec cmd {} +`?
---
- `\;`: one run per file; `{}` can go anywhere. Its exit status makes it a
  test (true when the command exits 0).
- `+`: as many files per run as fit, like xargs; `{}` must be last, right
  before `+`. It is always true; a failing run makes find exit non-zero.

## execdir (medium)
`-exec` vs `-execdir` vs `-ok` vs `-okdir`?
---
- `-execdir`: run the command from the match's folder, with `./name` for `{}`
  (no path race; refuses a relative folder in `PATH`).
- `-ok` / `-okdir`: like `-exec` / `-execdir`, but ask for confirmation on
  the terminal for each file (`\;` only).

## exec-sh (medium)
How do you run shell code per file from find safely?
---
`find . -name '*.jpeg' -exec sh -c 'for f; do mv "$f" "${f%.jpeg}.jpg"; done' sh {} +`.
Files arrive as positional parameters (`for f` loops over them; the `sh`
fills `$0`). Never put `{}` inside the quoted script: a name would run as
code.

## printf-names
`-printf` directives for the path: `%p`, `%P`, `%f`, `%h`, `%H`, `%d`?
---
- `%p`: the path as find found it.
- `%P`: the path without the starting point.
- `%f`: the base name.
- `%h`: the folder part (`dirname`).
- `%H`: the starting point it came from.
- `%d`: depth below the starting point (0 for the start).

## printf-meta (medium)
`-printf` directives for size and ownership: `%s`, `%k`, `%b`, `%m`, `%M`,
`%u`, `%g`, `%U`, `%G`, `%n`, `%i`?
---
- `%s`: size in bytes; `%k`: disk use in KiB; `%b`: disk use in 512-byte blocks.
- `%m`: mode in octal (`644`); `%M`: symbolic (`-rw-r--r--`).
- `%u` / `%g`: owner and group names; `%U` / `%G`: numbers.
- `%n`: hard link count; `%i`: inode number.

## printf-types (medium)
`-printf` directives `%y`, `%Y`, `%l`, `%F`?
---
- `%y`: type letter (`f`, `d`, `l`...).
- `%Y`: type of a symlink's target (`N` if broken, `L` for a loop).
- `%l`: a symlink's target text (empty for other files).
- `%F`: filesystem type.

## printf-times (medium)
`-printf` time directives: `%t`, `%T@`, `%TF`, `%A`, `%C`?
---
`%T`, `%A`, `%C` are modification, access and status change time, each
followed by a strftime letter: `%TY-%Tm-%Td`, `%TF` (date), `%TT` (time),
`%T@` (epoch seconds, with fraction). `%t`, `%a`, `%c` print the whole time
in `ctime` format. `-printf` adds no newline: end with `\n`.

## printf-format (medium)
Besides directives, what can a find `-printf` format hold?
---
- Escapes, handled by find itself: `\n` newline, `\t` tab, `\0` NUL, `\\`
  backslash. `%%` is a literal percent sign.
- A width between `%` and the letter: `%8s` pads on the left, `%-20f` on the
  right, so columns line up.

Use single quotes, so the shell leaves it all to find. This `-printf` is GNU
find's: BSD and macOS find don't have it.

## files0-from (hard)
What does `-files0-from FILE` do?
---
Reads the starting points from FILE (or `-` for stdin), NUL-separated, instead
of the command line: `git ls-files -z | find -files0-from - -newer stamp`.
No length limit and any name is safe.

## exit-status (medium, react)
What does find exit with when nothing matches?
---
0: no match is not an error. Non-zero means a problem: a missing starting
point, a permission denied while walking, a failed `-exec ... +`. To test for
matches, check the output: `[ -n "$(find . -name x -print -quit)" ]`.
