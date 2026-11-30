# Answer: Return success or failure

```sh
is_even() { return $(( $1 % 2 )); }
for n in 4 7; do
  if is_even "$n"; then echo "$n is even"; else echo "$n is odd"; fi
done > out.txt
```

- `return N` sets the function's exit status: 0 is success. Without return, it's
  the status of the last command.
- A status is a number from 0 to 255, for if and `&&`, not for data.

**Remember:** `return 0` for yes, non-zero for no.
