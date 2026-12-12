# Answer: Delete up to the first marker line

```sh
sed -i '0,/^---$/d' post.md
```

- A range `1,/re/` starts at line 1 and then looks for `/re/` from line 2 on, so
  when line 1 itself matches, the range runs to the *second* match. GNU sed's
  `0,/re/` also checks line 1, so it ends at the first match.
- awk ranges have the same rule: `NR==1,/re/` looks for the end from line 2.
  `awk 'f; /^---$/ && !f {f=1}'` prints after the first match.

**Remember:** GNU `sed '0,/re/'` ends at the first match even on line 1; `1,/re/` can't.
