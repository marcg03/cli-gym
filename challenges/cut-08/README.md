# Answer: Print fields in another order

```sh
awk -F, -v OFS=, '{print $3, $1}' people.csv > out.txt
```

- cut's field list is a set: `-f3,1` and `-f1,3` are the same, in input
  order. To reorder, use awk (or `paste` two cuts together).

**Remember:** cut keeps the input order; awk prints in any order.
