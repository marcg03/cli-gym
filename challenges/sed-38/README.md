# Answer: Fix an extraction that loses digits

```sh
sed -E 's/[^0-9]*([0-9]+) ms.*/\1/' requests.log > out.txt
```

- `.*` is greedy: it takes as much as it can and leaves the rest of the regex the
  least it can match. `[0-9]+` needs only one digit, so it gets only the last one.
- `[^0-9]*` can't take a digit, so the whole number is left for the group.
- sed has no lazy `.*?` as Perl does. Exclude characters instead.

**Remember:** a `.*` before a group eats into it; use `[^...]*` to stop it.
