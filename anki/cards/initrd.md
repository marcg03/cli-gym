# Initramfs and early boot

## what
Does the initrd contain ready-made kernel structures?
---
No: it is just an archive of files (cpio) that the bootloader puts in RAM
as raw bytes. The kernel builds its own state, unpacks those files into a
fresh in-memory filesystem, and runs `/init` from it.

## handoff (medium)
How does the kernel find the initrd?
---
The bootloader loads the kernel and the initrd into memory and passes the
initrd's address and size (and the command line) through the boot protocol:
x86 `boot_params`, or the device tree on ARM. EFI stub kernels can load it
themselves.

## rootfs (medium)
What is rootfs?
---
A tmpfs (ramfs without `CONFIG_TMPFS`) that the kernel always mounts as `/`
early in boot. The initramfs is unpacked into it. Since Linux 7.0 it sits
on an empty, immutable `nullfs` that is the true root.

## unpack-order (medium)
In what order does the kernel fill rootfs?
---
First the initramfs built into the kernel image (empty by default,
`CONFIG_INITRAMFS_SOURCE`), then the external one from the bootloader,
whose files win on conflict. Then it frees the initrd's memory.

## concat (hard)
Why can an initrd file hold several cpio archives?
---
The kernel unpacks archives one after another, each compressed or not.
Distros put an uncompressed archive with CPU microcode first, so the kernel
can load it very early, then the compressed main archive.

## generic (medium)
Is the kernel's initramfs code special-purpose?
---
Mostly generic: `init/initramfs.c` is a small `newc` cpio parser that
creates files with the normal VFS calls, decompresses with the shared
`lib/decompress_*` code, and `/init` starts through a normal `exec`.

## init-pid1
What happens to `/init` in the initramfs?
---
The kernel runs it as PID 1 (override: `rdinit=`). It must find and mount
the real root, then hand over to the real init (`switch_root`, or systemd
in the initrd); it never returns to the kernel.

## no-init (hard)
What if the initramfs has no `/init`?
---
The kernel falls back to its own code (`init/do_mounts.c`): it mounts the
device from `root=` and runs `init=`, or else tries `/sbin/init`,
`/etc/init`, `/bin/init`, `/bin/sh`. If none runs: panic "No working init
found".

## rescue-shell (medium, react)
How do you boot to a shell when the system's init is broken?
---
Add `init=/bin/sh` to the kernel command line (`rdinit=/bin/sh` for the
initramfs's shell). You get a root shell as PID 1, nothing else started,
root often mounted read-only (`mount -o remount,rw /`).

## initrd-vs-initramfs (hard)
Old initrd versus initramfs?
---
The old initrd was a filesystem image (ext2...) loaded as the block device
`/dev/ram0`, mounted, running `/linuxrc` that returned to the kernel.
initramfs is a cpio archive unpacked into rootfs, with no block device and no
filesystem driver needed. The file is still often called initrd.

## switch-root (medium)
How does the initramfs hand over to the real root?
---
Mount the real root (say on `/sysroot`), move `/dev`, `/proc`, `/sys`,
`/run` onto it, then `switch_root /sysroot /sbin/init`: it deletes the
initramfs files to free the RAM, moves the new root over `/`, chroots and
execs init. Since Linux 7.0 `pivot_root` works here too.

## async (hard)
Does the kernel wait for the initramfs to unpack before probing drivers?
---
No: since 5.13 it unpacks in the background (`initramfs_async=1`, the
default) while built-in drivers initialize, and waits for it only where it
must, before something reads files from rootfs: a usermode helper such as
`modprobe`, or `/init`.

## root-modules (medium)
The driver for the root disk (or the root filesystem) is a loadable module.
Where does the kernel load it from, when the `.ko` sits on that disk?
---
It can't load it from there: loading a module needs a mounted filesystem to
read the `.ko` from. So the root's storage and filesystem drivers must be
built in, or be in the initrd, whose `/init` loads them and then mounts the
real root.

- NixOS: `boot.initrd.availableKernelModules` puts modules in the initrd,
  loaded on demand (matching hardware appears, a filesystem is mounted); `boot.initrd.kernelModules` also
  loads them unconditionally there. `nixos-generate-config` fills the first
  from the detected hardware.

## where (medium)
Where is the initrd of the running kernel on Fedora, Debian, Arch and NixOS?
---
Fedora/RHEL `/boot/initramfs-$(uname -r).img`, Debian/Ubuntu
`/boot/initrd.img-$(uname -r)`, Arch `/boot/initramfs-linux.img` (per kernel
package). NixOS: in the store, linked from `/run/booted-system/initrd`
(`/run/current-system/initrd` after a rebuild may not be booted yet).

## microcode-only (medium, react)
`file` says the initrd is an "ASCII cpio archive" and `cpio -t` lists only
`kernel/x86/microcode/GenuineIntel.bin`. Where are the modules?
---
In a second, compressed cpio archive after it in the same file. The early
microcode archive comes first and uncompressed so the CPU is patched before
anything else; `cpio` stops at its end. `lsinitrd` or `3cpio -t` list every
archive; `3cpio -e` shows where each starts.

## lsinitrd-lib-modules (medium)
On NixOS, `lsinitrd FILE` prints `cd: /lib/modules: No such file or
directory` before the listing. Is the listing wrong?
---
No, it is harmless userspace noise. lsinitrd first guesses a kernel version
(`uname -r` if `systemd-detect-virt` is found, else the newest dir in
`/lib/modules`), used only to find an image when none is given. The NixOS
wrapper sets a PATH without systemd, and NixOS has no `/lib/modules`
(modules are under `/run/booted-system/kernel-modules`). `-k $(uname -r)`
skips the guess.
