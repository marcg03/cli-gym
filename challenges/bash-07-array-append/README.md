# Answer: Add elements to an array

```sh
list=(a b)
list+=(c d)
echo "${list[@]}" > out.txt
```

- `arr+=(x y)` appends elements. `arr+=x` (no brackets) would glue text onto the
  first element.

**Remember:** `arr+=(new)` appends.
