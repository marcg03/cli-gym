# Answer: Compare two numbers

```sh
n=$(wc -l < queue.txt)
if [ "$n" -gt 10 ]; then echo busy; else echo quiet; fi > out.txt
```

- Numbers compare with `-eq -ne -lt -le -gt -ge`. `>` inside `[ ]` would be a
  redirection.
- Strings compare with `=` and `!=`, and `-z "$s"` is true for an empty string.
- `[ count > 10 ]` is always true: `count` is just a non-empty word, and `> 10`
  writes a file named `10`.
- `[[ $n > 10 ]]` compares as text, where `9` comes after `10`.
- bash's `(( n > 10 ))` is a friendlier form of the same test.

**Remember:** `[ "$n" -gt 10 ]` compares numbers.
