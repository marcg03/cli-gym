# Same flag, different meaning

## h (medium)
`-h` in ls, du, df, sort, grep, and others?
---
Human sizes: `ls -lh`, `du -h`, `df -h`, `free -h`. Sort human sizes: `sort
-h`. No file names: `grep -h` (`-H` forces them). Help: many other tools.
Dereference: `chown -h`
and `touch -h` act on the link itself.

## n (medium)
`-n` in head, sed, sort, grep, echo, cat, and more?
---
Count: `head -n 5`, `tail -n 5`. Quiet (print only with `p`): `sed -n`.
Numeric: `sort -n`. Line numbers: `grep -n`, `cat -n`. No newline: `echo -n`.
Dry run: `make -n`, `rsync -n`, `git clean -n`. No DNS: `ss -n`, `netstat -n`,
`ip -n` (namespace!). Don't overwrite: `cp -n`, `mv -n`.

## i (medium)
`-i` in grep, sed, rm, cp, and more?
---
Ignore case: `grep -i`, `rg -i`, `fd -i`, `less -i`, `uniq -i` (sort says
`-f`). In place: `sed -i`, `perl -i`. Ask: `rm -i`, `cp -i`, `mv -i`, `ln
-i`. Interactive: `bash -i`, `docker run -i`. Identity file: `ssh -i`.
Interpreter: `nix-shell -i`. Itemize: `rsync -i`.

## r (medium)
`-r` and `-R` across tools?
---
Recursive: `grep -r` (`-R` also follows symlinks), `cp -r`/`-R`, `rm -r`/`-R`,
`chmod -R`, `chown -R`, `ls -R`, `diff -r`, `scp -r`. Reverse: `sort -r`, `ls
-r`, `journalctl -r`. Raw: `read -r` (keep backslashes), `jq -r`, `lsblk -r`.
Careful: `chmod -r` removes read permission.

## s (medium)
`-s` across tools?
---
Silent: `grep -s` (no errors), `cmp -s`, `curl -s`, `make -s`. Summary: `du
-s`. Symbolic: `ln -s`. Stable: `sort -s`. Size: `ls -s`, `truncate -s`.
Sleep interval: `tail -s`. Squeeze: `tr -s`, `cat -s`. Serial:
`paste -s`. Script mode: `parted -s`.

## p (medium)
`-p` across tools?
---
Parents: `mkdir -p` (no error if it exists). Preserve: `cp -p`. PID: `ps -p`,
`strace -p`, `gdb -p`, `pidstat -p`. Port: `ssh -p` (but `scp -P`!). Strip:
`patch -p1`. Prompt: `read -p`. Packages: `nix-shell -p`. Patch: `git log -p`,
`git add -p` (hunks). Print: `perl -p`. Ask: `xargs -p`.

## f (medium)
`-f` across tools?
---
Force: `rm -f`, `cp -f`, `mv -f`, `ln -f`, `gzip -f`, `git push -f`. File:
`tar -f`, `grep -f` (patterns), `make -f`, `nix eval -f`, `awk -f`,
`ssh-keygen -f`, `docker build -f`. Follow: `tail -f`, `journalctl -f`.
Fields: `cut -f`. Fold case: `sort -f`. Full: `ps -f`, `pgrep -f` (whole
command line). Background: `ssh -f`.

## t (medium)
`-t` across tools?
---
Separator: `sort -t,`, `join -t`. Time order: `ls -t`. Target folder: `cp -t`,
`mv -t`, `ln -t`. List: `tar -t`. Terminal: `ssh -t`, `docker run -t`. Trace:
`xargs -t`. Timestamp: `touch -t`. Type: `mount -t`, `fd -t`, `rg -t`, `dig -t`. Test the config: `nginx -t`,
`sshd -t`.

## k-v-x (medium)
`-k`, `-v` and `-x` across tools?
---
`-k`: key in `sort -k`, KiB in `df -k` and `du -k`, keep in `gzip -k` and
`tar -k`, insecure in `curl -k`, keep going in `make -k`. `-v`: invert in
`grep -v`; verbose almost everywhere else (`cp`, `mv`, `tar`, `rsync`, `ssh`,
`curl`); version in some (`node -v`, but `sort -V` / `ls -v` sort versions).
`-x`: whole line in `grep -x`, extract in `tar -x`, trace in `set -x` / `bash
-x`, X11 in `ssh -X`, one filesystem in `du -x`/`find -xdev`/`rsync -x`.

## l-c-d-u (medium)
`-l`, `-c`, `-d`, `-u` across tools?
---
`-l`: long in `ls -l`/`ps -l`, lines in `wc -l`, files only in `grep -l`,
login in `bash -l`, user in `ssh -l`. `-c`: count in `grep -c`/`uniq -c`,
bytes in `wc -c`/`head -c`, create in `tar -c`, command in `bash -c`, config
in `git -c`, format in `stat -c`. `-d`: delimiter in `cut -d`, duplicates in
`uniq -d`, date in `date -d`, the folder itself in `ls -d`, depth in `du -d`,
delete in `git branch -d`. `-u`: unique in `sort -u`, once-only in `uniq -u`,
update in `cp -u`, user in `ps -u`, UTC in `date -u`, unset is error in
`set -u`, unit in `journalctl -u`.

## a-e (hard)
`-a` and `-e` across tools?
---
`-a`: all in `ls -a`/`uname -a`/`ps -a`, archive in `cp -a`/`rsync -a`, text
in `grep -a`, append in `tee -a`, all tracked in `git commit -a`. `-e`:
pattern in `grep -e`, script in `sed -e`, escapes in `echo -e`, exit on error
in `set -e`, every process in `ps -e`, end in `journalctl -e`, exists in `test
-e`, command in `xterm -e`.
