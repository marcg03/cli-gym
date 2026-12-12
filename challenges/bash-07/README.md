# Answer: Add elements to an array

```sh
source servers.sh
servers+=('web 3' backup)
for s in "${servers[@]}"; do echo "$s"; done > out.txt
```

- `arr+=(x y)` appends elements. `arr+=x` (no brackets) would glue text onto the
  first element.

**Remember:** `arr+=(new)` appends.
