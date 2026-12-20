# Answer: Delete digits without losing letters

```sh
awk '{ gsub(/[[:digit:]]/, "") } 1' scores.txt > out.txt
```

- A class only works inside a bracket expression: `[[:digit:]]`. Alone,
  `[:digit:]` is a bracket listing the characters `: d i g i t`, so gawk
  deletes those letters and leaves the digits.
- gawk says nothing. GNU grep and sed refuse the same mistake with
  "character class syntax is [[:space:]], not [:space:]".

**Remember:** a class goes inside brackets, `[[:digit:]]`; gawk silently reads `[:digit:]` as a list of letters.
