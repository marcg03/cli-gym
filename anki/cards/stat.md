# stat

## default
What does plain `stat FILE` show?
---
Name, size, blocks, block size, type, device, inode, link count, mode (octal
and symbolic), owner, group, and the access, modify, change and birth times.
All of it comes from the inode, via the statx(2) system call.

## format-ids
`stat -c` codes for name, size, mode, owner?
---
`%n` name, `%N` quoted name with `-> target`, `%s` size, `%b` blocks of `%B`
bytes, `%a` octal mode, `%A` symbolic mode, `%F` type, `%U` / `%G` owner and
group names, `%u` / `%g` IDs, `%i` inode, `%h` hard links.

## format-times (medium)
`stat -c` codes for times?
---
`%x` `%y` `%z` `%w`: access, modification, change, birth as dates; `%X` `%Y`
`%Z` `%W`: the same in epoch seconds (`-` or 0 for birth if unknown).

## printf (medium)
`-c` vs `--printf`?
---
`-c FORMAT` adds a newline after each file and doesn't interpret escapes;
`--printf FORMAT` interprets `\n`, `\t` and adds nothing.

## follow-fs (medium)
`stat -L` and `stat -f`?
---
`-L` reports on the target of a symlink instead of the link. `-f` reports on
the filesystem holding the file: type (`%T`), block counts, free inodes.
