# Answer: Create an SSH key

```sh
ssh-keygen -t ed25519 -C marc@gym -f ~/.ssh/id_gym -N ''
```

- `-t` key type (ed25519 is the modern default), `-f` file, `-C` comment, `-N`
  new passphrase (empty for none; leave `-N` out to be asked).

**Remember:** `ssh-keygen -t ed25519 -C comment -f file`.
