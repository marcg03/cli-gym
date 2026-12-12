# Answer: Print chosen file fields with stat and find

```sh
(cd files && stat -c '%n %s' *) > stat.txt
find files -type f -printf '%f %s\n' > find.txt
```

- Same fields, different letters: stat `-c '%n %s %Y %U'`, find `-printf '%p
  %s %T@ %u\n'` (`%f` is the base name; add `\n` yourself), `date +%s`, `git log
  --format='%h %s'`, `ps -o pid,comm`, `lsblk -o NAME,SIZE`, `df --output=target,pcent`.
- stat's `%n` is the name as you passed it, so run it inside the folder or strip
  the path.

**Remember:** stat `-c '%n %s'` and find `-printf '%f %s\n'`: same fields, own letters.
