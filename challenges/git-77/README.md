# Answer: Attach a note to a commit

```sh
git notes add -m 'reviewed by Ana'
```

- Notes hang extra text on a commit without changing its hash. `git log` shows
  them; they live in `refs/notes/commits` and are not pushed by default.

**Remember:** `git notes add -m`.
