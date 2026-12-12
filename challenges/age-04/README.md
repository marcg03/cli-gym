# Answer: Decrypt with your key

```sh
age -d -i key.txt -o restic.txt restic.age
```

- `-i` names an identity file (secret key); repeat it to try several. An SSH
  private key works too, if the file was encrypted to that SSH public key.
- Without `-o` the plain text goes to the terminal.

**Remember:** `age -d -i key.txt file.age`.
