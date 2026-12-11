# VFS

## permission-check (medium)
Which kernel layer checks file permissions?
---
The VFS, for every filesystem: during path lookup and `open`,
`inode_permission()` checks the mode bits (and ACLs) against the process's
credentials. A filesystem can replace it with its own `->permission`
(NFS, FUSE ask the server or daemon).

## check-order (hard)
In what order does the kernel check access to a file?
---
DAC first: owner, group or other bits, then POSIX ACLs, with capabilities
like `CAP_DAC_OVERRIDE` able to override. If DAC allows it, LSMs (SELinux,
AppArmor, Landlock) can still deny. They can't grant what DAC refused.

## acl-storage (medium)
Where are POSIX ACLs stored?
---
In extended attributes (`system.posix_acl_access`, and
`system.posix_acl_default` on folders). `getfacl`, `setfacl`; `ls -l` shows
a `+` after the mode.
