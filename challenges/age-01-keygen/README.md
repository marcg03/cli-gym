# Answer: Make an age key

```sh
age-keygen -o key.txt
```

- The file holds the secret key (`AGE-SECRET-KEY-1...`) and, as a comment, the
  public key (`age1...`), which it also prints. The public key is the
  "recipient": what others encrypt to. The secret key is the "identity".
- `-o` creates the file readable only by you; `> key.txt` would not.

**Remember:** `age-keygen -o key.txt`.
