# Virtual terminals and the Linux console

## vt
What is a virtual terminal (VT)?
---
A terminal the kernel itself emulates on the screen and keyboard: `/dev/tty1` to
`/dev/tty63`, one shown at a time. The kernel does the drawing and the escape
sequences, as the `linux` terminal type.

## switch
How do you switch between virtual terminals?
---
Ctrl-Alt-F1 to F12 (plain Alt-Fn from a text VT), or `chvt N`. `fgconsole`
prints the number of the one shown.

## tty0
What is the difference between `/dev/tty0` and `/dev/tty1`?
---
`/dev/tty0` is whichever VT is shown now; `/dev/tty1` is always the first. (And
`/dev/tty`, with no number, is the controlling terminal of the process.)

## term-linux
What can a program assume on a text VT (TERM=linux)?
---
8 colors (16 with bold as bright), no 256 or 24-bit color, no italics, and a
font of at most 512 glyphs, so many Unicode symbols show as a box or `?`.

## kernel-console (medium)
What is the kernel console, and how do you choose it?
---
Where kernel messages (printk) go: `console=tty0` for the current VT,
`console=ttyS0,115200` for a serial port, several allowed, on the kernel
command line. `/dev/console` is the last one named. `dmesg -n` sets which
levels reach it.

## default-console (medium)
With no `console=` on the kernel command line, where do kernel messages go?
---
To the first device found that can be a console: a graphics card first (the
VT console, `tty0`, on the framebuffer), then a serial port. So a laptop shows
them on its text VTs, and a machine or VM with no graphics falls back to
`ttyS0`. The gym's VMs don't rely on this: microvm.nix's qemu runner passes
`console=ttyS0`, and qemu wires that port to the terminal you ran it from.

## proc-consoles (medium)
How do you see which kernel consoles are active, and which one is
`/dev/console`?
---
`cat /proc/consoles`: one line per registered console (`tty0`, `ttyS0`,
`netcon0`), with flags in parentheses. `E` enabled, `C` preferred: that one
is `/dev/console`, `p` used for the printk buffer. Normally the last
`console=` given is the preferred one.

## console-type-twice (hard, react)
The command line has `console=ttyS1 console=tty0 console=tty1`. Messages show
on `tty0` and `ttyS1`, not `tty1`, and `/dev/console` is `tty0`. Why?
---
When one device type is named twice, the kernel uses only the first of that
type, and `/dev/console` becomes the first registered device, not the last
named; graphics consoles register before serial ones. The last `console=tty1`
still matters to systemd, which starts its login console there.

## pty-no-printk (medium, react)
A driver logs an error at level 0 (emerg). Does it appear in your terminal
emulator, tmux pane or ssh session?
---
No. Those are pseudo-terminals run by userspace programs, never kernel
consoles, so printk doesn't write to them at any level. You see the message
only by reading the log: `dmesg`, `journalctl -k`. Broadcasts that do reach
ptys are userspace `wall`: journald walls emerg messages logged by programs
(`ForwardToWall=yes`), but not the ones it copies from the kernel.

## getty
What puts a login prompt on a virtual terminal?
---
A getty (`agetty` on most distributions): it opens the tty, sets its speed and
modes, prints `/etc/issue`, reads your user name and runs `login`.

## login-chain (medium)
What runs between a VT and your shell when you log in on the console?
---
getty sets up the tty and reads the name, then execs `login`, which checks the
password through PAM, sets your user, opens a session and execs your shell, with
the tty as its controlling terminal.

## autovt (medium)
How does systemd start gettys on VTs?
---
On demand: logind starts `autovt@ttyN.service` (an alias of `getty@`) when you
switch to a VT, for up to `NAutoVTs` (6) VTs. `getty@tty1` is started at boot.
`systemctl start getty@tty4` starts one by hand.

## serial-getty
How do you get a login prompt on a serial console?
---
`serial-getty@ttyS0.service` (agetty with the port's speed), started
automatically for the kernel's `console=ttyS0`. VMs and boards use it, often
with no VT at all.

## compositor-vt (medium)
How does a Wayland compositor take over a VT?
---
logind gives the session its VT; the compositor switches it to graphics mode,
so the kernel stops drawing text there, and opens the GPU and input devices
through logind. Ctrl-Alt-Fn then reaches the compositor, which asks logind to
switch VTs.

## fbcon (medium)
What draws the text on a VT on modern hardware?
---
fbcon, the kernel's framebuffer console, on top of the GPU driver's framebuffer
(DRM/KMS). `setfont` changes its font, `loadkeys` its keymap (NixOS:
`console.font`, `console.keyMap`); neither affects Wayland.

## openvt (medium)
What do `openvt` and `deallocvt` do?
---
`openvt -c 5 -- cmd` runs a command on VT 5 (`-s` also switches to it).
`deallocvt` frees VTs that no program has open.

## showkey (medium)
What does `showkey` show, and where does it work?
---
The keycodes (or `-s` scancodes, `-a` bytes) of the keys you press, by putting
the keyboard of a text VT in raw mode. Only on the console, not in a terminal
emulator; it ends 10 seconds after the last key.

## sysrq (hard)
What is the magic SysRq key?
---
Alt-SysRq plus a letter goes straight to the kernel, even when everything else
hangs: `r` takes the keyboard back from a compositor, `e`/`i` send SIGTERM/SIGKILL
to all processes, `s` syncs, `u` remounts read-only, `b` reboots. Enabled by
`kernel.sysrq`.
