# Answer: Match a pattern and pull out parts

```sh
while read -r v; do
  [[ $v =~ ^v([0-9]+)\. ]] && echo "${BASH_REMATCH[1]}"
done < versions.txt > out.txt
```

- `=~` matches an extended regular expression. Don't quote the pattern, or it is
  taken as plain text.
- `BASH_REMATCH[0]` is the whole match, `[1]` the first group, and so on.

**Remember:** `[[ $s =~ re ]]`, then `${BASH_REMATCH[1]}`.
