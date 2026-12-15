# Answer: Find a host in a hashed known_hosts file

```sh
ssh-keygen -q -F db.gym -f known_hosts > out.txt
```

- Hashed entries look like `|1|salt|hash ssh-ed25519 AAAA...`: grep can't
  find the name. `-F` hashes the name the same way and compares.
- It prints a `# Host db.gym found: line 2` header; `-q` drops it. A port
  other than 22 is written `[db.gym]:2222`. `-f` picks the file (default
  `~/.ssh/known_hosts`).
- `-lF HOST` prints the fingerprint instead; `-R HOST` removes the entries.

**Remember:** `ssh-keygen -F HOST` finds a host's entries in known_hosts, hashed or not.
