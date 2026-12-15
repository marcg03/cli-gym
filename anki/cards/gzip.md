# gzip

## basics
What does `gzip f` do to `f`?
---
Replaces it with `f.gz` (same mode and times). `gunzip f.gz` (or `gzip -d`)
does the reverse. Folders aren't archived: `-r` compresses each file inside.

## keep-stdout
`-k`, `-c`, `-f`?
---
- `-k`: keep the input file.
- `-c`: write to stdout, keep the input (`gzip -c f > other.gz`).
- `-f`: overwrite existing output, compress links, write to a terminal.

## levels
`-1` to `-9`?
---
`-1` (`--fast`) fastest, `-9` (`--best`) smallest, `-6` default. Higher levels
cost CPU on compression only; decompression speed barely changes.

## inspect
`-l` and `-t`?
---
- `-l`: compressed size, uncompressed size (from the trailer, modulo 4 GiB),
  ratio, name.
- `-t`: test integrity (CRC and length); exit 1 if damaged.

## z-tools
`zcat`, `zless`, `zgrep`, `zdiff`?
---
Work on gzip files without unpacking: `zcat` (= `gzip -dc`), `zless`,
`zgrep` (grep options pass through), `zdiff`/`zcmp`. They also read plain
files.

## name-time (medium)
What do `-n` and `-N` do?
---
The header stores the original name and modification time. `-n` leaves them
out when compressing (reproducible output); `-N` restores them when
decompressing.

## concat (medium)
What happens with `cat a.gz b.gz > c.gz`?
---
A valid gzip file with two members: `zcat c.gz` prints a's then b's content.
Log rotation and parallel compressors rely on it.

## gz-vs-others (medium)
gzip vs bzip2 vs xz vs zstd?
---
gzip: fast, everywhere, moderate ratio. bzip2: slower, a bit smaller. xz:
smallest, slow to compress. zstd: gzip-or-better ratio at much higher speed,
wide level range (`-1`..`-19`, `--ultra -22`), multithreaded with `-T0`.
`pigz` is a parallel gzip.

## suffix (hard)
`-S SUF` in gzip?
---
Uses SUF instead of `.gz` when compressing, and accepts it when
decompressing: `gzip -d -S .z f.z`.
