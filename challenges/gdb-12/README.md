# Answer: Log every call without stopping

```sh
gdb -q -batch -ex 'dprintf charge,"%d\n",cents' -ex run ./shop 2>/dev/null | grep -x '[0-9]*' > out.txt
```

- `dprintf LOCATION,"format",args` prints and continues: printf debugging
  without recompiling. The long form is a breakpoint with
  `commands` / `silent` / `print cents` / `continue` / `end`.

**Remember:** `dprintf loc,"fmt",args`.
