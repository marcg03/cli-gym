# LUKS

## key-in-ram (medium)
Your laptop has a LUKS disk. Why is it less protected asleep than powered off?
---
While the disk is unlocked, the kernel (dm-crypt) keeps its key in RAM, and
suspend to RAM keeps RAM powered, so the key is still there. The lock screen
only guards the session. Powering off removes the key (RAM fades within
seconds, longer if chilled), and the next boot needs the passphrase again.
`cryptsetup luksSuspend` wipes the key from kernel memory and blocks the
disk's I/O until `luksResume`; a plain suspend doesn't do that for you.
