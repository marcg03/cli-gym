# Answer: Compare two numbers

```sh
n=$(wc -l < queue.txt)
if [ "$n" -gt 10 ]; then echo busy; else echo quiet; fi > out.txt
```

- Numbers compare with `-eq -ne -lt -le -gt -ge`. `>` inside `[ ]` would be a
  redirection.
- Strings compare with `=` and `!=`, and `-z "$s"` is true for an empty string.
- bash's `[[ ]]` and `(( n > 10 ))` are friendlier forms of the same tests.

**Remember:** `[ "$n" -gt 10 ]` compares numbers.
