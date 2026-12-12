# Answer: Return success or failure

```sh
is_even() { return $(( $1 % 2 )); }
while read -r n; do
  if is_even "$n"; then echo "$n"; fi
done < numbers.txt > out.txt
```

- `return N` sets the function's exit status: 0 is success. Without return, it's
  the status of the last command.
- The status is for if and `&&`, not for data: a number from 0 to 255.

**Remember:** `return 0` for yes, non-zero for no.
