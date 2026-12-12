# Answer: Choose by pattern

```sh
while read -r f; do
  case $f in
    *.jpg | *.png) echo "image: $f" ;;
    *) echo "other: $f" ;;
  esac
done < files.txt > out.txt
```

- `case word in pattern) ...;; esac` runs the first branch whose glob pattern
  matches. `|` separates alternatives, and `*)` catches the rest.
- Scripts use it to handle options: `case $1 in start) ...;; stop) ...;; esac`.

**Remember:** `case $x in *.jpg) ...;; *) ...;; esac`.
