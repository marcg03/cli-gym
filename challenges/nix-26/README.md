# Answer: Compare what two builds need on disk

```sh
nix path-info -S -f . cli static | sort -k2 -nr > sizes.txt
```

- `-S` adds the closure size column: the NAR sizes of the path and its whole runtime closure (everything it references, recursively). Here `cli` is small itself but drags in the runtime, so it costs more than `static`.
- `-s` (`--size`) is the path's own NAR size; `-sS` prints both columns. `-h` (`--human-readable`) prints `0.3 MiB` instead of bytes.
- `-r` (`--recursive`) lists every path of the closure; `nix path-info -rS` with `sort -nk2` finds what makes a closure big. `nix why-depends a b` says why `a` needs `b`.
- The sizes are NAR sizes (the serialised path), not what `du` reports on disk, so `du` totals don't match.
- path-info only reads the store database: it doesn't build. An installable that isn't built yet prints "not valid"; build first.
- Legacy: `nix-store -q --size PATH` gives one path's size; there is no closure-size flag.
- Userspace: sizes come from the Nix store database.

**Remember:** `nix path-info -S` (`--closure-size`): the size of a path plus everything it references; `-s` is the path alone, `-h` makes both readable.
