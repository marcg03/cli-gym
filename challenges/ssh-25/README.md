# Answer: Hide the host names in known_hosts

```sh
ssh-keygen -H -f known_hosts
rm known_hosts.old
```

- It keeps the original as `known_hosts.old`, names and all: delete it.
- `HashKnownHosts yes` in ssh_config hashes new entries as they are added;
  `-H` converts the ones already there. Hashing hides names from someone who
  reads the file, at the cost of `grep`.

**Remember:** `ssh-keygen -H` hashes every host name in known_hosts.
