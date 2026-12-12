# Answer: Take characters 3 to 5 in two tools

```sh
cut -c 3-5 codes.txt > cut.txt
while read -r l; do echo "${l:2:3}"; done < codes.txt > bash.txt
```

- cut, awk's `substr()`, sed line numbers and `head`/`tail` count from 1 and take
  a range or a start and a length; bash `${var:offset:length}`, Python slices and
  jq string slices count from 0.
- `cut -c 3-5` is first-to-last (inclusive); `${l:2:3}` is offset 2, length 3;
  `awk '{print substr($0, 3, 3)}'` is start 3, length 3.

**Remember:** cut and awk count from 1; bash `${v:off:len}` counts from 0.
