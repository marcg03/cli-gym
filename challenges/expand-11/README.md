# Answer: Cut the end off a value

```sh
file=photo.jpeg
echo "${file%.jpeg}.png" > out.txt
```

- `${var%pattern}` removes the shortest match of pattern from the end.
- `${var%%pattern}` removes the longest: with `file=a.tar.gz`, `${file%.*}` is
  `a.tar` and `${file%%.*}` is `a`.
- A classic loop: `for f in *.jpeg; do mv "$f" "${f%.jpeg}.jpg"; done`.

**Remember:** `${var%suffix}` strips the end.
