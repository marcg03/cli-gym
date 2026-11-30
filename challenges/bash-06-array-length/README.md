# Answer: Count the elements of an array

```sh
colors=(red 'dark green' blue)
echo "${#colors[@]}" > out.txt
```

- `${#arr[@]}` is the number of elements. `${#arr[1]}` is the length of one
  element.

**Remember:** `${#arr[@]}` counts elements.
