# Depth limits across tools

## flags
Limit the depth in find, fd, rg, du, tree, ls?
---
find `-maxdepth N` (and `-mindepth`), fd `-d N` (`--max-depth`, also
`--min-depth`, `--exact-depth`), rg `--max-depth N` (`-d`), du `-d N`
(`--max-depth`), tree `-L N`. ls has none: `-R` is unlimited, `-d` lists the
folder itself.

## counting (medium)
What is depth 1?
---
In find, fd, rg, du and tree, depth 1 is a direct child of the start folder;
find's depth 0 is the start itself (`-mindepth 1` leaves it out).
`du -d 0` = `du -s`, the total.

## find-order (medium, react)
Why does find warn about `-maxdepth` after `-name`?
---
`-maxdepth` is a global option: it applies to the whole search wherever you
put it, so find wants it first: `find . -maxdepth 2 -name '*.md'`. Tests like
`-name` are evaluated left to right per file.

## git-depth (hard, react)
`git clone --depth 1 ../repo` still copies the whole history. Why?
---
For a plain local path git clones by copying or hard-linking objects and
ignores `--depth` (it warns). Use `file:///path/to/repo`. `--depth` is
history depth; `--filter=blob:none` and `--sparse` limit contents instead.
