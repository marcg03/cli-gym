# Landlock

## what
What is Landlock?
---
A Linux security module that lets any process, without privileges, restrict its
own file system (and, since 6.7, TCP bind and connect) access. Restrictions are
inherited and can never be lifted. Linux 5.13+.

## model (medium)
How does a Landlock rule set work?
---
It "handles" some access rights (forbids them all), then rules allow some of
those again beneath given paths. `landlock_create_ruleset`, `landlock_add_rule`,
`landlock_restrict_self`; it needs `no_new_privs` first.

## abi (hard)
What is the Landlock ABI version?
---
A number that grows as the kernel learns new rights (2: refer, 3: truncate, 4:
TCP ports, 5: ioctl on devices, 6: signals and abstract sockets). A program
asks for the version and handles only rights the kernel knows.

## stacking (medium)
What happens when a Landlock-restricted process adds another rule set?
---
Both apply: each layer can only take away. Up to 16 layers.

## enabled (medium, react)
Why might Landlock do nothing on a kernel that has it?
---
It must be in the active LSM list: `cat /sys/kernel/security/lsm`. The boot
option `lsm=landlock,...` turns it on (NixOS lists it in `security.lsm` by
default).

## tools
Which tools apply Landlock from the shell?
---
`setpriv --landlock-access` and `--landlock-rule` (util-linux 2.40+) and
`landrun`. Browsers and other sandboxes call the API directly.
