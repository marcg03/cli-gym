# Answer: Log every call without stopping

```sh
gdb -q -batch -ex 'dprintf charge,"%d\n",cents' -ex run ./shop
```

- `dprintf LOCATION,"format",args` prints and continues: printf debugging
  without recompiling. The long form is a breakpoint with
  `commands` / `silent` / `print cents` / `continue` / `end`.

**Remember:** `dprintf loc,"fmt",args`.
