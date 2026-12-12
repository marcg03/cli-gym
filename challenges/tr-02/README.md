# Answer: Delete characters

```sh
tr -d ' ()-' < phones.txt > out.txt
```

- `-d` deletes every character in the set.
- Put `-` last in a set, or tr may read it as a range like `a-z`.

**Remember:** `tr -d 'chars'` removes characters.
