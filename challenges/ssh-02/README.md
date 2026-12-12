# Answer: Show a key's fingerprint

```sh
ssh-keygen -lf id_ana.pub > out.txt      # 256 SHA256:... ana@gym (ED25519)
```

- `-l` prints the fingerprint, the short form servers and `ssh-add -l` show.
  `-E md5` gives the old colon format some tools still print.

**Remember:** `ssh-keygen -lf key`.
