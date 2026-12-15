# Answer: Make awk use a new output separator

```sh
awk -v OFS=, '{$1 = $1} 1' staff.txt > out.txt
```

- `print` alone prints `$0` as it was read. Only when a field is assigned
  does awk rebuild `$0`, joining the fields with OFS.
- A bare `1` is a pattern that is always true: its default action prints the
  line.

**Remember:** Assign any field (`$1 = $1`) to rebuild `$0` with OFS.
