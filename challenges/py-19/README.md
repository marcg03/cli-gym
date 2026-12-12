# Answer: Find a slow import

```sh
python3 -X importtime -c 'import app' 2> out.txt
```

- `-X importtime` prints, on stderr, self and cumulative microseconds per
  import, nested; sort by the second column to find the culprit.
- Other `-X` options: `-X dev` (extra warnings and checks),
  `-X faulthandler`, `-X tracemalloc`, `-X frozen_modules=off`.

**Remember:** `python -X importtime`.
