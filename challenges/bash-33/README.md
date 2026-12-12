# Answer: Do arithmetic in other bases

```sh
echo $(( 8#$(cat perms.txt) + 16#$(cat mask.txt) )) > out.txt
echo $(( 8#755 + 16#1f ))
```

- `BASE#digits` in `$(( ))` reads any base from 2 to 64; `0x1f` and `0755`
  also work. Gotcha: a leading zero means octal, so `$(( 08 ))` is an error.
  `printf '%x' 255` converts back.

**Remember:** `$(( 16#ff ))`, `8#755`; leading 0 = octal.
