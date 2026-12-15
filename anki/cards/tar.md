# tar

## modes
tar's main modes: `-c`, `-x`, `-t`, `-r`, `-u`, `-d`?
---
- `-c` create, `-x` extract, `-t` list.
- `-r` append files, `-u` append only newer ones (plain archives only).
- `-d` (`--diff`) compare the archive with the files on disk.

`-f FILE` names the archive (`-f -` is stdin/stdout); without `-f` tar uses
`$TAPE` or a tape device.

## option-styles (medium)
`tar -czf x.tgz dir` vs `tar czf x.tgz dir` vs `tar -cfz x.tgz dir`?
---
The first two are the same (old style allows no dash). In `-cfz`, `f` takes
the next word as its argument: the archive becomes `z`, and `x.tgz` is a file
to add. Keep `f` last in a group, or write `-f FILE` separately.

## compression
`-z`, `-j`, `-J`, `--zstd`, `-a`?
---
gzip, bzip2, xz, zstd; `-a` (`--auto-compress`) picks by the archive's suffix
when creating. When reading, GNU tar detects the compression itself: `tar
-xf x.tar.zst` just works. `-I 'zstd -19'` uses any compressor command.

## change-dir
What does `-C DIR` do, and where can it go?
---
Changes into DIR before the following names (creating) or before extracting.
Positional: `tar -cf x.tar -C /etc nginx -C /var/www site` packs `nginx` and
`site` without their parent paths.

## strip
What does `--strip-components=N` do?
---
On extraction, removes the first N path parts of each member:
`app-2.1/bin/app` with N=1 lands as `bin/app`. Members with fewer parts are
skipped.

## exclude (medium, react)
Why does `tar -cf x.tar dir --exclude=.git` warn "has no effect"?
---
`--exclude` (like most tar options) is positional: it applies to names given
after it. Write `tar -cf x.tar --exclude=.git dir`. Patterns match any path
component; `--exclude-vcs`, `--exclude-caches`, `--exclude-from=FILE` help.

## lists
`-T FILE`, `--null`, `-X FILE`?
---
- `-T FILE` (`--files-from`): names to archive, one per line (`-` = stdin).
- `--null`: the list is NUL-separated (`find -print0 | tar --null -T -`).
- `-X FILE` (`--exclude-from`): exclusion patterns from a file.

## extract-select (medium)
How do you extract only some members?
---
Name them after the archive: `tar -xf x.tar dir/file`. Names are literal;
`--wildcards '*.conf'` allows patterns. `-O` writes them to stdout instead of
files; `-k` refuses to overwrite existing files; `--skip-old-files` skips
them quietly.

## leading-slash (medium, react)
What does "Removing leading `/' from member names" mean?
---
tar stores `/etc/hosts` as `etc/hosts`, so extracting never overwrites the
system by surprise: it lands under the current folder (or `-C`). `-P`
(`--absolute-names`) keeps the slash.

## permissions-owner (medium)
How does tar handle owners and modes on extraction?
---
As root, it restores owners (`--same-owner`) and full modes (`-p`). As a
normal user, files are owned by you and the umask applies (unless `-p`).
`--numeric-owner` uses IDs, not names; `--owner=0 --group=0` sets them when
creating.

## links (medium)
How does tar store symlinks and hard links?
---
Symlinks as symlinks (`-h` / `--dereference` stores what they point to). Hard
links once, with later names as links to the first. `--hard-dereference`
stores each name as a full file.

## transform (hard)
`--transform` (`--xform`)?
---
A sed `s` expression applied to member names when creating or extracting:
`--transform 's,^proj,app-1.0,'`. Flags at the end: `x` extended regex, `r`
`s` `h` limit to regular names, symlink targets, hard link targets.

## verbose
`-v` and `-vv`?
---
`-v` prints each name processed; `-vv` (or `-tvf`) prints `ls -l` style lines
with mode, owner, size and date. `--totals` prints the bytes written at the
end.

## reproducible (hard)
How do you make a tarball byte-for-byte reproducible?
---
Fix everything that varies: `--sort=name --mtime='2026-01-01 00:00Z' --owner=0
--group=0 --numeric-owner --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime`,
and compress with `gzip -n`.

## incremental (hard)
What does `--listed-incremental=SNAR` do?
---
Keeps a snapshot file of what was archived; the next run with the same file
archives only changes (and records deletions). Restore the full archive, then
each increment in order, with `--listed-incremental=/dev/null`.

## tarbomb (medium, react)
What is a tarbomb, and how do you avoid one?
---
An archive whose members have no common top folder: extracting it scatters
files into the current folder. List first (`tar -tf x.tar | head`), and
extract into a new folder with `-C`.
