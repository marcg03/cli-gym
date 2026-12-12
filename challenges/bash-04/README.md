# Answer: Pick an element of an array

```sh
source servers.sh
echo "${servers[3]}" > out.txt
```

- Indexes start at 0 in bash, so index 3 is the fourth element.
- `${servers[3]}` needs the braces: `$servers[3]` is the first element followed by
  the text `[3]`.

**Remember:** `${arr[i]}`, counting from 0.
