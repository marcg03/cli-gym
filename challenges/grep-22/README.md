# Answer: Collect every hashtag

```sh
grep -o '#[^ ]*' posts.txt > out.txt
```

- `grep -o '#.*'` gives `#summer #lake` as one match: `.*` is greedy, so from
  the first `#` the match runs to the end of the line. A regex match starts as
  far left as it can and is as long as it can be (leftmost longest).
- `[^ ]*` stops at the next space, so each tag is its own match.
- Without `-o` the length of the match doesn't matter: grep prints the whole
  line either way. That is why `grep -x '#.*'` and `grep '^#'` select the same
  lines, but `-o` shows the difference.

**Remember:** with `-o`, `.*` eats the rest of the line; match up to a stop
character instead (`[^ ]*`).
