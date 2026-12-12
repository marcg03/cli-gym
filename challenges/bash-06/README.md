# Answer: Count the elements of an array

```sh
source servers.sh
echo "${#servers[@]}" > out.txt
```

- `${#arr[@]}` is the number of elements. `${#arr[1]}` is the length of one
  element. Counting words would count `web 1` as two.

**Remember:** `${#arr[@]}` counts elements.
