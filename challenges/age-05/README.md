# Answer: Encrypt to text you can paste

```sh
age -a -R recipient.txt -o note.txt.age note.txt
```

- `-a` (armor) writes base64 between `-----BEGIN AGE ENCRYPTED FILE-----` lines
  instead of binary. `age -d` reads both without an option.
- `gpg -a` is the same idea.

**Remember:** `-a` for armored text.
