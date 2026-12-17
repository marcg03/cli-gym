# overlayfs

## what
What is overlayfs?
---
A union file system: it shows an upper (writable) folder over one or more lower
(read-only) folders as one tree. Container images, live CDs and
`nixos-rebuild build-vm` use it.

## layers
What are `lowerdir`, `upperdir`, `workdir` and the mount point of an overlay?
---
The read-only layers (top first, `:`-separated), the layer that receives
changes, an empty scratch folder on the upper's file system, and the merged
view. The scratch folder is where the kernel prepares new upper entries before
renaming them into place, so nothing appears half-made.

## copy-up (medium)
What happens when you write to a lower file through an overlay?
---
"Copy up": the whole file is copied to the upper layer first, then changed. The
lower file never changes. Renaming a lower folder may fail with `EXDEV` unless
`redirect_dir=on`.

## whiteout (medium)
How does an overlay remember that a lower file was deleted?
---
A whiteout in the upper layer: a character device 0/0 with the same name. A
deleted-then-recreated folder is marked opaque (`trusted.overlay.opaque=y`) so
the lower one doesn't show through.

## images (medium)
How do container images use overlays?
---
Each image layer is a lower folder, stacked in order; each container gets its
own upper layer. `podman image inspect` lists layers; `podman diff` shows a
container's upper changes.

## rootless (hard)
How do rootless containers get overlays?
---
Since Linux 5.11 overlayfs can be mounted in a user namespace; before that,
`fuse-overlayfs` did it in user space. Idmapped layers come with kernel 6.x.

## workdir-why (medium)
Why does overlayfs need a workdir, and why on the upper's file system?
---
The kernel builds things there before they appear in upperdir: a directory
or special file being copied up, a whiteout, an opaque directory. When
it's complete, a `rename(2)` moves it into upperdir in one step, so a crash
never leaves a half-copied file in the merged view (regular files can use an
`O_TMPFILE` in upperdir instead). rename can't cross file systems, hence the
same-fs rule (mount fails otherwise). The kernel uses `WORKDIR/work` (and
`index/` with `index=on`), so `workdir=` must not point inside another
overlay's. All kernel side, inside the syscall that triggered the copy-up.

## workdir-shared (hard, react)
Two overlay mounts share one workdir (or upperdir). What happens?
---
The kernel locks them per mount. With `index=on` the second mount is
refused ("in-use as upperdir/workdir of another mount"); without it, it
mounts with only a kernel warning, and accessing files through both is
undefined behaviour. Give each overlay its own upper and work directory.
