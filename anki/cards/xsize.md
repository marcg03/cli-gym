# Sizes and units across tools

## k-vs-ki
`K`, `KB` and `KiB`?
---
KiB = 1024 bytes, kB/KB = 1000 bytes. Most Linux tools print 1024-based sizes
with a bare letter (`ls -h` shows `1.5M` for 1.5 MiB), so a bare `K M G` is
usually 1024-based. Exceptions to watch: `--si`, `df -H`, `dd ... MB`.

## human-flags
`-h` vs `--si` in ls, du and df?
---
`-h`: powers of 1024 (`ls -lh`, `du -h`, `df -h`, `free -h`). `--si`: powers of
1000 (`ls --si`, `du --si`; `df -H` is the same). `free --si` too. `lsblk` and
`lvs` print 1024-based (`lsblk -b` / `lvs --units b` for bytes).

## coreutils-suffixes
Size arguments in coreutils (`dd bs=`, `truncate -s`, `head -c`, `split -b`)?
---
`K M G T` and `KiB MiB GiB`: 1024-based. `KB MB GB`: 1000-based. So `truncate
-s 1M` is 1048576 bytes, `-s 1MB` is 1000000. `dd bs=1k` = 1024.

## find-size (medium, react)
Why does `find -size -1M` find only empty files?
---
find rounds each size up to the unit before comparing: any non-empty file under
1 MiB counts as 1M, which isn't less than 1. Use bytes (`-size -1048576c`) or
`k`. Units: `c` bytes, `k` KiB, `M` MiB, `G` GiB; the default `b` is 512-byte
blocks.

## blocks (medium)
What unit is a bare number in `du`, `df`, `ls -s`, `find -size`?
---
`du`, `df`, `ls -s`: 1024-byte blocks (512 with `POSIXLY_CORRECT`; set with
`-B`, `--block-size`, or `BLOCK_SIZE`). `find -size 4`: 512-byte blocks.
`stat -c %b`: blocks of `%B` bytes (usually 512). `ls -l`: bytes.

## du-apparent (medium, react)
`du -h file` says 4.0K for a 10-byte file, and 0 for a 1G sparse file. Why?
---
du counts disk blocks used, not the length. `du --apparent-size` (or `-b` =
apparent bytes) gives the length, as `ls -l` and `stat -c %s` do.

## numfmt
Convert between bytes and human sizes in a script?
---
`numfmt --to=iec 1572864` gives `1.5M`; `--to=si` uses 1000; `--to=iec-i`
gives `1.5Mi`. `numfmt --from=iec 2G` gives bytes. `--field 2` picks a column,
`--header` skips the first line. `sort -h` sorts human sizes (`ls -h` style).

## systemd-sizes (medium)
`MemoryMax=512M` and `SystemMaxUse=1G` in systemd: base?
---
1024-based: systemd sizes with `K M G T` are powers of 1024. `MemoryMax=` also
takes a percent of RAM (`80%`) or `infinity`.

## nix-sizes (hard)
`nix-collect-garbage --max-freed 1G`, `nix-store --gc --max-freed`, `min-free`
in nix.conf: units?
---
Nix size options take a plain number of bytes or a `K M G T` suffix, 1024-based.
`nix path-info -S` prints bytes; `-h` prints human sizes.
