# Answer: Keep spaces in a line

```sh
echo "a    b" > out.txt
```

- Unquoted, `echo a    b` gets two arguments, `a` and `b`, and prints them with
  one space between.
- Quotes keep the text as one argument, spaces and all.
- Double quotes still expand `$var` and `$(cmd)`. Single quotes don't.

**Remember:** quotes keep spaces.
