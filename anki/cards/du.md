# du

## basics
`du -s`, `-h`, `-d N`, `-a`, `-c`?
---
- `-s`: one total per argument.
- `-h`: human units.
- `-d N` (`--max-depth`): lines only down to N levels.
- `-a`: files too, not only folders.
- `-c`: a grand total line.

## blocks-vs-size (medium, react)
Why does du show far less (or more) than ls -l?
---
du counts allocated disk blocks; ls shows the byte size. Sparse files (holes)
use fewer blocks, small files use whole blocks (4 KiB each). `--apparent-size`
(`-b` in bytes) gives sizes like ls.

## hard-links (medium)
How does du count hard links?
---
Once: the first name met gets the space, later names count 0 (per command
line). `-l` counts them every time.

## filters (medium)
`--exclude`, `-x`, `-t`?
---
- `--exclude=GLOB`: skip matching names (`--exclude-from=FILE`).
- `-x`: stay on one filesystem.
- `-t SIZE`: only entries at least SIZE (`-t -SIZE`: at most).

## rank
How do you list the biggest folders here?
---
`du -h -d 1 . | sort -h` (or `du -sh * | sort -h`). `sort -h` understands
`K`, `M`, `G`.

## units (medium)
`-k`, `-m`, `-B`, `--si`?
---
du counts in KiB by default. `-m` MiB, `-B 1M` any unit, `-b` bytes (apparent),
`--si` powers of 1000.
