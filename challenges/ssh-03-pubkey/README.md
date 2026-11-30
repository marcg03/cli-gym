# Answer: Rebuild a lost public key

```sh
ssh-keygen -y -f id_ana > id_ana.pub
```

- The private key file contains everything needed to derive the public key;
  `-y` prints it.

**Remember:** `ssh-keygen -y -f private`.
