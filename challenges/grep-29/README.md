# Answer: Print only what follows a marker

```sh
grep -oP 'id=\K[0-9]+' events.txt > out.txt
```

- `-P` uses Perl-compatible regexes: `\K` drops what was matched so far from
  the output, `(?<=id=)` (lookbehind) does the same, `\d` is a digit.
- `-P` is GNU grep with PCRE2; other greps lack it. `user_id=` has `id=`
  too: add `\b` if that must not count.

**Remember:** `grep -oP 'prefix\Kwanted'`.
