# Answer: Pick an element of an array

```sh
colors=(red green blue)
echo "${colors[1]}" > out.txt
```

- `name=(a b c)` creates an indexed array. Indexes start at 0 in bash.
- `${colors[1]}` needs the braces: `$colors[1]` is the first element followed by
  the text `[1]`.

**Remember:** `${arr[i]}`, counting from 0.
