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
- `modules.builtin`: every built-in module, meaning built-in code that
  could have been a `.ko` (not core code). A file written at kernel build
  time (`modules.builtin.modinfo` beside it holds their modinfo). The
  running kernel has no complete list; `/proc/config.gz` shows `=y` options,
  not module names.
- the `.ko` files and `modules.dep`: which modules can be loaded, and what
  each pulls in. On disk, next to `modules.builtin`.

`modinfo` reads the disk side only: it prints the `.ko` path (often
compressed, `.ko.xz` or `.ko.zst`), or
`(builtin)` for a built-in, but never says whether a module is loaded.

## builtin-list (hard)
What exactly ends up in `modules.builtin`, and who writes it?
---
The kernel build, from the `.modinfo` section of `vmlinux`. `MODULE_LICENSE()`
in code compiled into the image also records `file=<path>`, and the build
turns each one into a line `kernel/<path>.ko`. So it lists every built-in
source that declares itself a module: in practice drivers and features whose
option is tristate and was set to `=y`.

- Not listed: core code that can only be built in (`printk`, `workqueue`,
  `rcupdate`): it has no `MODULE_LICENSE`, even when it has parameters.
- Not listed: loadable modules, built or loaded. Those are `modules.order`
  and the `.ko` files.
- It never changes while the kernel runs: a file on disk, read by `modprobe`
  and `modinfo` (userspace).

## sysmod-vs-builtin (hard)
Is `/sys/module` a subset or a superset of the `modules.builtin` list?
---
Neither; they overlap. Both sides are kernel, but one is live and one is a
build-time file.

- Only in `/sys/module`: loaded `.ko` modules, and core code with a visible
  parameter (`printk`, `kernel`, `rcupdate`, `workqueue`), which is never a
  module.
- Only in `modules.builtin`: built-in modules with no visible parameter
  (permission 0 doesn't count), no `MODULE_VERSION` and no driver registered
  under the module's name. The kernel makes no directory for them.
- In both: built-in modules that have one of those three, e.g.
  `firmware_class` (parameter `path`).

To tell a loadable module's directory from a built-in's: only a loadable one
has `initstate`.

## builtin-names (medium, react)
You compare `modules.builtin` with `ls /sys/module` and get mismatches for
names you know are in both. Why?
---
Different spellings of the same module. `modules.builtin` keeps the build
path and file name, dashes included (`kernel/drivers/hid/hid-generic.ko`);
`/sys/module`, `lsmod` and parameter names use the module name, where the
build turns `-` into `_` (`hid_generic`). Strip the path and `.ko`, change
`-` to `_`, then compare.

- `modprobe` accepts either spelling (`modprobe hid-generic` works), which
  hides the difference until you compare raw lists.

## modinfo-loaded (medium, react)
`modinfo foo` succeeds and prints details. Is `foo` loaded?
---
Not necessarily. `modinfo` is userspace and only reads files: the `.ko` on
disk, or `modules.builtin.modinfo` for a built-in. Success means installed
for this kernel version, not loaded.

- `filename: (builtin)`: built in, so always active.
- A `.ko` path: ask the kernel. `lsmod` (`/proc/modules`) or
  `/sys/module/foo/initstate` (`live`) say whether it is loaded now.

It doesn't find everything either. By name it only searches
`/lib/modules/$(uname -r)/` (another version with `-k`), through the
`modules.dep` and builtin index files that `depmod` writes:

- A `.ko` loaded with `insmod /some/path/foo.ko` is live but `modinfo foo`
  says "not found"; `modinfo /some/path/foo.ko` reads the file directly.
- Core code that is never a module (`printk`, `workqueue`) is always there,
  yet `modinfo printk` fails: it's not in `modules.builtin.modinfo`.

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

## deps-symbols (medium)
How does a module come to depend on another one?
---
Through symbols. Module code calls functions that the kernel image or other
modules export. At build time `modpost` records which modules supply them
in the module's modinfo (`depends: a,b`). At load time the kernel links each
undefined symbol against exported symbols of the kernel and of modules
already loaded; one missing: `Unknown symbol` in `dmesg`, load fails.

- Kernel side: linking, refusal. It never loads the dependency itself.
- Userspace side: loading `a` and `b` first (`modprobe`).

## depmod (medium)
What does `depmod` produce, and who reads it?
---
Userspace (kmod). It scans every `.ko` of one kernel version and writes, next
to them: `modules.dep` (each module and what it needs), `modules.alias`
(device and other aliases to module), `modules.symbols`, `modules.softdep`,
`modules.devname`, `modules.builtin.bin`, plus `.bin` indexes that
`modprobe` and `modinfo` actually read. The kernel never reads them.

- Run after installing modules. NixOS runs it when it builds the system's
  modules tree (`kmod` aggregator), so there's nothing to run by hand.

## modprobe-insmod (medium)
`insmod` vs `modprobe`: what does each do for you?
---
Both userspace. `insmod path/to/foo.ko args` hands that one file to the
kernel: no dependencies, no config, no search. `modprobe foo` finds `foo`
by name or alias in the depmod indexes, loads its dependencies first, and
applies `/etc/modprobe.d` (options, install, softdep, blacklist).
`rmmod foo` removes one module; `modprobe -r foo` also removes the
dependencies nothing else uses.

## softdep (hard)
Module `a` needs module `b` at runtime but calls none of its symbols. How
does `modprobe` know to load `b`?
---
A soft dependency: `softdep a pre: b` (or `post:`) in `/etc/modprobe.d`, or
`MODULE_SOFTDEP("pre: b")` in `a`'s source, which `depmod` copies into
`modules.softdep`. Userspace only: the kernel neither sees nor enforces it,
and `insmod` ignores it. Typical: a driver that picks a crypto or PHY module
by name at runtime.

## export-gpl (hard)
`EXPORT_SYMBOL` vs `EXPORT_SYMBOL_GPL`: what does `MODULE_LICENSE` change?
---
Kernel side, at load. A module whose `MODULE_LICENSE` isn't GPL-compatible
(or is missing: "unspecified") taints the kernel `P` and can't link
`EXPORT_SYMBOL_GPL` symbols: they count as missing (`Unknown symbol`).
`EXPORT_SYMBOL` symbols are open to any module. Which one applies is the
exporting code's choice.

## symbol-ns (hard)
A module fails with "uses symbol ... from namespace X, but does not import
it". What is that?
---
Kernel side. Exports can sit in a namespace (`EXPORT_SYMBOL_NS(sym, "X")`)
so only modules that declare `MODULE_IMPORT_NS("X")` (modinfo `import_ns`)
may use them. Missing import: the kernel refuses the load (only a warning
with `CONFIG_MODULE_ALLOW_MISSING_NAMESPACE_IMPORTS`). It keeps internal
APIs (e.g. `USB_STORAGE`, imported by `uas`) private to the modules meant
to use them.

## init-exit (medium)
What are `module_init` and `module_exit`, and what if a module has no exit?
---
The contract with the kernel. `module_init(fn)`: the kernel calls `fn`
after loading; nonzero return means the load fails and the module is freed.
`module_exit(fn)`: called on unload, must undo everything init did. A module
with init but no exit can't be unloaded (`EBUSY`) unless the kernel allows
forced unloading. Built in, the same init runs once at boot as an initcall
and the exit code is dropped.

## vermagic (hard)
Why can't you load a `.ko` built for another kernel? Why must modules be
rebuilt for every kernel?
---
Kernel side checks: the module's `vermagic` (release plus options like SMP,
preempt, mod_unload) must equal the kernel's (`version magic '...' should be
'...'`), and with `CONFIG_MODVERSIONS` each imported symbol's CRC must match
(`disagrees about version of symbol`). Behind it: Linux has no stable
in-kernel API or ABI; structs and functions change every release. So
out-of-tree modules are rebuilt per kernel: DKMS, or on NixOS
`boot.extraModulePackages` built from `config.boot.kernelPackages`.

## signing (hard)
How does module signing work, and what happens to an unsigned module?
---
Kernel side, `CONFIG_MODULE_SIG`. The build appends a signature to the end
of each `.ko`; at load the kernel checks it against keys built into the
kernel (or added to its secondary trusted keyring). Unsigned or unknown key: loaded
anyway with taint `E`, unless enforcement is on (`CONFIG_MODULE_SIG_FORCE`,
`module.sig_enforce=1`, or lockdown), then refused. `modinfo` shows
`signer`/`sig_key` for signed modules.

## unload (medium, react)
`rmmod foo` fails with "Module foo is in use". What holds it?
---
Kernel side refusal. Either other modules depend on it (`lsmod`'s "Used
by" names them, `/sys/module/foo/holders/`), or something holds a reference:
an open device file, a mounted filesystem, a network interface, a socket
(`refcnt` above 0 with no holders). Release that (close, umount, `ip link
del`) or unload the dependents first (`modprobe -r` does).

## syscalls (medium)
Which syscalls load and unload modules, and who does the linking?
---
`init_module(image, len, params)` takes the module's bytes from memory;
`finit_module(fd, params, flags)` takes a file descriptor, so the kernel
knows the file (for signing policy and LSMs) and can decompress it
(`MODULE_INIT_COMPRESSED_FILE`, used by recent kmod). `delete_module(name,
flags)` unloads. All need `CAP_SYS_MODULE`. The kernel parses the ELF,
relocates and links it itself; userspace only finds and reads the file and
passes the parameter string.

- `kernel.modules_disabled=1` (sysctl, one-way until reboot) refuses all
  further loads and unloads.

## modalias (medium)
A USB stick is plugged in. How does its driver module get loaded?
---
- Kernel: the bus driver sees the device and sends a uevent with
  `MODALIAS=usb:v...p...` describing it.
- Module side: the driver's `MODULE_DEVICE_TABLE` becomes `alias` lines in
  its modinfo, which `depmod` collects into `modules.alias`.
- Userspace: udev's rule `ENV{MODALIAS}=="?*", RUN{builtin}+="kmod load"`
  looks the alias up and loads the matching module(s) through libkmod.

At boot, `udevadm trigger` replays uevents for devices found before udev
started (coldplug).

## request-module (hard)
`mount -t ext4` or `ip link add type dummy` works although the module wasn't
loaded. Who loaded it?
---
The kernel asked userspace: `request_module("fs-ext4")` or
`"rtnl-link-dummy"` runs the program in `/proc/sys/kernel/modprobe` as
`modprobe -q -- <name>`. The module declares the matching alias
(`MODULE_ALIAS_FS("ext4")`, `MODULE_ALIAS_RTNL_LINK("dummy")`). On NixOS the
`modprobe` activation step writes kmod's `modprobe` store path there.

## modprobe-d (medium)
What can `/etc/modprobe.d/*.conf` say?
---
Userspace only (`modprobe` reads it; the kernel and `insmod` don't):
`options foo k=v` (parameters on every load), `alias name foo`,
`blacklist foo` (ignore foo's own aliases), `install foo <cmd>` (run a
command instead of loading), `remove foo <cmd>`, `softdep foo pre: bar`.
`modprobe -c` prints the merged result. NixOS: `boot.extraModprobeConfig`,
`boot.blacklistedKernelModules`, and Ubuntu's blacklist by default
(`boot.modprobeConfig.useUbuntuModuleBlacklist`).
