# Answer: Find when a line appeared

```sh
git log -S prod.db --format=%s > out.txt
```

- `-S text` (the pickaxe) lists commits where the number of occurrences of the
  text changed: where it was added or removed. `-G regex` matches changed lines.

**Remember:** `git log -S 'text'`.
