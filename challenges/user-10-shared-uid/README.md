# Answer: Find a second name for a uid

```sh
id -u alice                                  # 1000
getent passwd | awk -F: '$3 == 1000 { print $1 }'
```

- Kernel: a user is only a number, so two `/etc/passwd` lines with uid 1000
  are one user: same files, same processes, same rights.
- Userspace: `ls -l` turns 1000 into the first matching name (`alice`), so
  files made by the other account look like hers. `useradd -o` allows this.

**Remember:** same uid = same user; look for duplicates in field 3.
