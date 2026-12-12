# Answer: Use + in a sed regex

```sh
sed -E -i 's/[0-9]+/N/g' prices.txt
```

- sed and grep read basic regexes (BRE) by default, where `+`, `?`, `|`, `(` and
  `{` are plain characters: `s/[0-9]+/N/` only matches a digit followed by a real
  `+`. `-E` switches to extended regexes (ERE), where they are operators. GNU BRE
  also takes `\+`.
- awk, `grep -E`, `[[ =~ ]]` and `find -regextype posix-extended` use ERE; rg and
  `grep -P` use Perl-like regexes.

**Remember:** sed and grep default to BRE, where `+ ? | ( {` are literal: add `-E`.
