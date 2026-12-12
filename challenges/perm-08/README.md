# Answer: Find files whose owner was deleted

```sh
find /srv -nouser > out.txt
ls -ln /srv/web     # the bare numbers: 1500, 1501
```

- Kernel: the inode stores only the owner's number (uid). Deleting an account
  removes a line from `/etc/passwd`; the kernel never hears of it.
- Userspace: "no owner" is a verdict of `find` and `ls`, which look each uid up
  through NSS (`/etc/passwd`) and find nothing, so `ls` prints the number.
- `-nouser` catches every dead uid at once (here two); `-uid N` only one.
  `-nogroup` is the same test for the group, a separate question: a file with a
  living owner and a dead group is not one of them.

**Remember:** `find -nouser` (and `-nogroup`): uids with no passwd line.
