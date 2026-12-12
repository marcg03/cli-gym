# Answer: Collapse repeated lines

```sh
uniq events.txt > out.txt
```

- `uniq` removes repeated lines, but only when they're next to each other.
- That's why it usually comes after `sort`.

**Remember:** `uniq` collapses adjacent duplicates.
