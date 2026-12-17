# Kernel modules

## what
What is a kernel module, and what kinds of code are modules?
---
A unit of kernel code, built either into the kernel image (built-in) or as a
separate `.ko` file loaded at runtime (loadable). Kinds: device drivers,
filesystems (`ext4`, `btrfs`), networking (`bridge`, `wireguard`,
netfilter), crypto and compression, virtualization (`kvm`, `kvm_intel`),
and infrastructure other code uses (`firmware_class`).

## no-isolation (medium)
A loadable module crashes. What happens, and why does the kernel care where
modules come from?
---
A module runs in kernel space, in the kernel's own address space, with no
isolation: a bug is an oops or panic of the whole kernel, and a malicious
module owns the machine. Hence module signing (`CONFIG_MODULE_SIG`,
`module.sig_enforce=1`) and taint flags (`O` out of tree, `E` unsigned),
which bug reports check.

## not-modules (hard)
Which parts of the kernel can never be modules?
---
The core: the scheduler, memory management, and the security modules
(SELinux, AppArmor, Landlock: "LSM" is not a loadable module, they are chosen
at boot with `lsm=`). They must exist before any module could load. Custom
scheduling policies come from BPF (`sched_ext`), not from modules.

## kvm-dev (medium, react)
`modprobe kvm` succeeds but there is no `/dev/kvm`. Why?
---
`/dev/kvm` is registered when the vendor module initializes: `kvm_intel` or
`kvm_amd` calls into `kvm`, which then creates the device. `kvm` alone is
the shared code. Load `kvm_intel`/`kvm_amd` (it pulls in `kvm`); if it
fails, check that virtualization is enabled in the firmware setup.

## sys-module (medium)
What does `/sys/module` contain? Does every module have a directory there?
---
One directory per loaded loadable module, plus some built-in ones. A
built-in module gets a directory only if it has a parameter visible in
sysfs, a `MODULE_VERSION`, or a driver registered under its module name
(e.g. most PCI drivers). Many built-ins have none. Core kernel parameters
without a module prefix show up under `/sys/module/kernel/`.

## builtin-param (medium)
How do you set a parameter of a module built into the kernel, and when can
you see or change it in `/sys/module/<mod>/parameters/`?
---
At boot, on the kernel command line: `<mod>.<param>=<value>` (e.g.
`firmware_class.path=/opt/fw`). It shows in `parameters/` only if the driver
declared it with a nonzero permission, and is writable at runtime only if
that permission has a write bit. Permission 0: settable at boot, invisible
in sysfs.

- `modprobe` also reads `<mod>.<param>=` from `/proc/cmdline` for loadable
  modules, so the same syntax works for both.

## why-firmware-class (easy)
`firmware_class` is built into the kernel, so why does
`/sys/module/firmware_class/` exist?
---
Because it has a parameter, `path`, declared with permission 0644. At boot
the kernel creates a `/sys/module/<mod>/parameters/` entry for every visible
parameter of a built-in module, and with it the module's directory.

## loadable-files (hard)
Which files in `/sys/module/<mod>/` exist only for a loadable module?
---
- `refcnt`: users holding it (needs `CONFIG_MODULE_UNLOAD`)
- `holders/`: modules that depend on it
- `initstate`: `coming`, `live` or `going`
- `coresize`, `initsize`: memory used
- `taint`: taint flags it brought (e.g. `O` out of tree, `E` unsigned)
- `sections/` (root only), `notes/`: ELF sections and their addresses
- `srcversion`, `version`: only if the module carries them

`parameters/`, `drivers/` and `version` can also exist for built-ins.

## lsmod-builtin (medium, react)
A feature works, but its module isn't in `lsmod`, and `modprobe -r` says
"Module X is builtin". Where is the list of such modules?
---
`lsmod` reads `/proc/modules`, which lists loadable modules only. A built-in
module is part of the kernel image: it can't be listed there, unloaded or
reloaded. The full list is `modules.builtin` next to the kernel's modules:
`/lib/modules/$(uname -r)/` on most distributions,
`/run/booted-system/kernel-modules/lib/modules/$(uname -r)/` on NixOS.
`modinfo` reads `modules.builtin.modinfo` there, so it works on built-ins
too.

## sources (medium)
Four places tell you about kernel modules. Which question does each answer?
---
- `lsmod` (`/proc/modules`): which loadable modules are loaded now. Live,
  from the kernel. No built-ins.
- `/sys/module/`: loaded modules plus some built-ins (those with a visible
  parameter, a version or a registered driver). Live. Never a module that
  isn't loaded.
- `modules.builtin`: every built-in module. A file written at kernel build
  time (`modules.builtin.modinfo` beside it holds their modinfo). The
  running kernel has no complete list; `/proc/config.gz` shows `=y` options,
  not module names.
- the `.ko` files and `modules.dep`: which modules can be loaded, and what
  each pulls in. On disk, next to `modules.builtin`.

`modinfo` reads the disk side only: it prints the `.ko` path (often
compressed, `.ko.xz` or `.ko.zst`), or
`(builtin)` for a built-in, but never says whether a module is loaded.

## intree (medium, react)
`modinfo` shows `intree: Y`. Does that mean the module is built into the
kernel?
---
No. `intree` says where the code came from: the kernel's own source tree.
The build adds it only to loadable in-tree modules (`.ko` files); a
built-in's modinfo has no `intree` line at all. Built-in vs loadable is the
`filename` line: `(builtin)` or a `.ko` path.

- No `intree` on a `.ko`: an out-of-tree module (nvidia, zfs, your own
  `make M=`). Loading it taints the kernel with `O`.
- Out-of-tree code is always loadable: building it into the image means
  adding it to the tree.

## y-or-m (medium)
What decides whether a piece of kernel code is built-in or a loadable
module?
---
A choice made when the kernel is configured, per option: `=y` builds it into
the image, `=m` makes a `.ko` file, `=n` leaves it out. Nothing about the
code itself; the same driver can be either, and distributions choose
differently. Core code (scheduler, memory, LSMs) only offers `y` or `n`.

- Built-in: in memory from boot, can't be unloaded. A built-in driver with
  no matching hardware just registers and idles.
- Loadable: `modprobe` reads the `.ko` from a filesystem and hands it to the
  kernel (`finit_module`); once loaded it lives in kernel memory, not in
  any filesystem.

## blacklist-builtin (hard, react)
You add `blacklist foo` to `/etc/modprobe.d/` (or boot with
`modprobe.blacklist=foo`), reboot, and `foo` is still active. `lsmod` doesn't
list it. Why, and what works?
---
`foo` is built in. Both blacklists are read by `modprobe` (userspace), and
only stop it loading a `.ko` file; built-in code never goes through
`modprobe`. Same for `module_blacklist=`, which the kernel checks when a
`.ko` is loaded. For a built-in:

- its own parameter, if it has one (`foo.enable=0` style), or
- `initcall_blacklist=<function>` on the kernel command line: skips that
  init function at boot. It takes the init function's name, not the module
  name (find it with `initcall_debug`), and needs `CONFIG_KALLSYMS`
  (default `y`, NixOS keeps it).

Even for loadable modules, `blacklist` only stops loading by alias
(hardware, autoload): `modprobe foo` by name still loads it. To block that
too: `install foo /bin/false`.
