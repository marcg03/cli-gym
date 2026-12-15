# Answer: Relabel a key

```sh
ssh-keygen -c -C ana@gym -f id_old
```

- The comment is only a label (shown by `ssh-add -l` and at the end of the
  public key line); the key itself stays the same.
- It rewrites the private key (asking for the passphrase if it has one) and
  the `.pub` file next to it.

**Remember:** `ssh-keygen -c -C COMMENT -f KEY` changes a key's comment.
