# Answer: Match a digit in grep -E

```sh
grep '[0-9]' notes.txt > out.txt      # or: grep -P '\d' notes.txt
```

- `\d` is Perl syntax: `grep -P`, rg, Python and PCRE know it. In grep's BRE and
  ERE it isn't a digit: GNU grep warns "stray \ before d" and matches a plain `d`.
- `[0-9]` or `[[:digit:]]` work in every flavor: grep, sed, awk, find
  `-regex`, `[[ =~ ]]`.

**Remember:** `\d` is only Perl-style (`grep -P`, rg); `[0-9]` or `[[:digit:]]` work everywhere.
