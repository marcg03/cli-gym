# Answer: Count an array the same way in bash and zsh

```sh
echo "${#servers[@]}"
```

- In bash, an array name without an index means element 0, so `${#servers}`
  is the length of `web 1` (5 characters). In zsh it means the whole array,
  so `${#servers}` is the number of elements (7).
- `${#servers[@]}` is the element count in both shells.
- Surprise: `${#servers[1]}` is 5 in both shells, but for different elements:
  bash counts from 0 (`web 2`), zsh from 1 (`web 1`).
- All of this is the shell's own parsing, in userspace. zsh behaves like bash
  with `setopt ksh_arrays` (also set by `emulate sh` or `emulate ksh`).

**Remember:** `${#arr}` counts elements only in zsh; `${#arr[@]}` works in both.
