# Firmware loading

## what
What is "firmware" in the kernel's firmware loader, and is it always
proprietary?
---
A blob of code or data that a driver uploads to its device (WiFi card, GPU,
Bluetooth chip) at load or probe time. It runs on the device, not on the CPU.
Most of it is closed binaries that vendors allow to be redistributed (the
`linux-firmware` collection), but not all: some is free software or just
calibration data.

## search-order (medium)
A driver asks for firmware file `foo/bar.bin`. Where does the kernel look,
in order?
---
1. the `firmware_class.path` directory, if set (empty by default)
2. `/lib/firmware/updates/$(uname -r)/`
3. `/lib/firmware/updates/`
4. `/lib/firmware/$(uname -r)/`
5. `/lib/firmware/`

The name is relative to each directory. First match wins.

## path-param (medium)
What is `/sys/module/firmware_class/parameters/path`? Does it hold firmware?
---
The `path` parameter of the kernel's firmware loader (`firmware_class`): one
extra directory searched before the default list. It holds no firmware, only
a path, and only one (not a list, at most 256 characters). Empty by default.

- At boot: `firmware_class.path=/dir` on the kernel command line.
- At runtime: write to that file as root (`echo -n /dir > ...`).

## who-loads (medium)
Who reads the firmware file from disk: the kernel or udev?
---
The kernel itself, with direct filesystem reads, when the driver asks for
it. The old way (the kernel asks userspace through a uevent and
udev or a helper writes the file into sysfs) is only a legacy fallback,
`CONFIG_FW_LOADER_USER_HELPER`, off or unused on most systems.

## already-loaded (medium, react)
You fixed `firmware_class.path` (or copied the missing file in), but the
device still doesn't work. Why?
---
The path is only read when a driver requests firmware, usually when it loads
or probes the device. Firmware already requested (or already failed) is not
retried: reload the module (`modprobe -r` then `modprobe`) or rebind the
device, or reboot.

## newline (medium, react)
`echo /opt/fw > /sys/module/firmware_class/parameters/path` and every
firmware load still fails with error -2. Why?
---
`echo` adds a newline and the kernel keeps it: the directory is now
`"/opt/fw\n"`, which doesn't exist. Write it with `echo -n` (or `printf`).
The kernel docs warn about this.

## nixos (hard)
NixOS has no `/lib/firmware`. How does its kernel find firmware?
---
NixOS merges every package in `hardware.firmware` into one store path
(by default compressed with zstd on kernel 5.19+; the kernel unpacks it) and writes
`${hardware.firmware}/lib/firmware` into
`/sys/module/firmware_class/parameters/path` during activation, at every boot
and every `switch` (activation script `udevd`, or nixos-init).

- It also writes `options firmware_class path=...` to
  `/etc/modprobe.d/firmware.conf`, which only matters if `firmware_class` is
  a loadable module (it is normally built in).
- Before that, in the initrd, the parameter is still empty: the firmware
  that initrd modules need is copied into the initrd's own `/lib/firmware`,
  a default path.

## builtin (medium)
Can firmware live inside the kernel image itself? Which wins, that or
`/lib/firmware`?
---
Yes: `CONFIG_EXTRA_FIRMWARE` names files (from `CONFIG_EXTRA_FIRMWARE_DIR`,
default `/lib/firmware`) that are copied into the kernel binary at build
time. The loader checks these built-in blobs first, before any filesystem
path. Distribution kernels usually leave it empty; it is for firmware needed
before any filesystem or initrd is available.

## in-tree (medium)
Does the Linux source tree ship firmware?
---
Mostly no. The tree's old `firmware/` folder was deleted in Linux 4.14
(2017); those files live in the separate `linux-firmware` repository, which
distributions package. A few old drivers still carry firmware as C byte
arrays in their source, typically where the firmware's own source is in the
tree too (e.g. the `aic7xxx` SCSI sequencer, built from `aic7xxx.seq`).

## device-flash (medium)
Your SSD, the UEFI, the embedded controller and many USB devices run
firmware. Does the kernel's firmware loader load it?
---
No: that firmware is stored in the device's own flash and runs without the
host's help. The loader only handles devices whose firmware is lost at power
off and must be uploaded by the driver each time. Updating flashed firmware
is a separate job: `fwupd` (`fwupdmgr`), with files from the LVFS, or the
vendor's tool.

## microcode (hard)
How does CPU microcode get loaded at boot, and does it survive a reboot?
---
Early: the kernel looks, before unpacking the initrd, for an uncompressed
cpio at its start holding `kernel/x86/microcode/GenuineIntel.bin` (or
`AuthenticAMD.bin`) and applies it to each CPU. It can also be built in with
`CONFIG_EXTRA_FIRMWARE`. It is volatile: the CPU forgets it at every power
cycle, so it is applied again on every boot.

- NixOS: `hardware.cpu.intel.updateMicrocode` (or `amd`) prepends the
  microcode image to the initrd (`boot.initrd.prepend`).
- `dmesg | grep microcode` shows the revision in use.
