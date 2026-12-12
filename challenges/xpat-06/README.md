# Answer: Match a regex in bash's [[ =~ ]]

```sh
re='^[A-Z]{2}-[0-9]{4}$'
while read -r id; do
  if [[ $id =~ $re ]]; then echo "$id"; fi
done < ids.txt > out.txt
```

- `[[ =~ ]]` takes an ERE, but any *quoted* part is matched literally:
  `[[ $id =~ "^[A-Z]{2}" ]]` looks for the text `^[A-Z]{2}`. Leave the regex
  unquoted, or keep it in a variable and write `=~ $re`.
- `case` and `[[ $x == pattern ]]` use globs instead: `[[ $id == [A-Z][A-Z]-* ]]`.

**Remember:** In `[[ $x =~ $re ]]` the regex must be unquoted (quoted = literal).
