# Paths across tools

## trailing-slash-rsync
`rsync -a src dst/` vs `rsync -a src/ dst/`?
---
Without the slash, rsync copies the folder: `dst/src/...`. With it, rsync
copies the contents: `dst/...`. Only rsync cares; `cp`, `mv` and `scp` treat
`src` and `src/` alike.

## cp-into-existing (medium, react)
`cp -r src dst`: when does it make `dst/src`?
---
When `dst` already exists, cp copies *into* it, so you get `dst/src`; when it
doesn't, `dst` becomes the copy. `cp -rT src dst` always treats dst as the
target itself; `cp -r src/. dst/` copies the contents, dotfiles included.

## symlink-target (medium, react)
`ln -s data/file links/f`: where does the link point?
---
To `links/data/file`: a symlink's target is resolved from the folder that holds
the link. Write the path as seen from there (`../data/file`), or let `ln -r`
compute it.

## follow-letters
`-P`, `-H`, `-L` in cp, find and du?
---
`-P`: never follow symbolic links (find's and du's default; `cp -r` default).
`-H`: follow links named on the command line only. `-L`: follow every link.
Same letters in all three; `rsync` uses `-L`/`--copy-links` and keeps links
with `-l` (part of `-a`); `tar -h` follows; `ls -L` shows the target's info.

## link-slash (react)
`latest` is a symlink to a folder. `ls -l latest` vs `ls -l latest/`, `rm latest`
vs `rm -r latest/`?
---
Without the slash the link itself: `ls` shows the link line, `rm` removes the
link. With the slash the folder it points to: `ls` lists it, `rm -r latest/`
deletes the contents of the target (and fails on the link). Same for `find
latest` (just the link) vs `find latest/`.

## resolve (medium)
`readlink`, `readlink -f`, `realpath`, `pwd -P`?
---
`readlink link`: the target exactly as stored. `readlink -f` / `realpath`:
the full absolute path with every link resolved (`-m` allows missing parts).
`realpath --relative-to=DIR p`: a relative path. `pwd -P`: the physical
current folder; `pwd` / `$PWD` keep the logical path you `cd`'d through.

## tar-slash (medium)
`tar -cf a.tar /etc/hosts` then extract: where does it go?
---
Into `./etc/hosts`: GNU tar strips the leading `/` when creating ("Removing
leading `/' from member names"), so extraction is relative to where you are
(or `-C dir`). `-P` keeps absolute names.

## basename-slash
`basename /a/b/`, `dirname /a/b/`, `${p##*/}` with `p=/a/b/`?
---
`basename` and `dirname` ignore a trailing slash: `b` and `/a`. The bash
expansion doesn't: `${p##*/}` is empty. Strip it first: `p=${p%/}`.

## compressor-symlink (medium, react)
`zstd -dc link.zst` prints "is a symbolic link, ignoring". Why, and do gzip and xz do the same?
---
Compressors refuse symlinked file arguments so they never replace or delete a
link's target. zstd refuses even with `-c`; `gzip -dc` and `xz -dc` follow the
link and only refuse when they would write next to it (`gzip -d link.gz`).
Fix: read it on stdin (`zstd -dc < link.zst`), `-f`, or `readlink -f` it.
