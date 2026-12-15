# Answer: Stop the largest memory user from inside top

Type `M`, `k`, Enter, Enter, `q`: 5 keys.

- `k` targets the first row by default, so sort first: `M` puts the largest
  memory user on top. The default signal is 15 (TERM).
- Sorting by memory is RES, what is in RAM: not VIRT.

**Remember:** sort, then `k` Enter Enter.
