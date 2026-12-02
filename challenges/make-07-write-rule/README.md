# Answer: Write a rule

```make
hello: hello.c
	gcc -o hello hello.c
```

- `target: prerequisites`, then the commands, each indented with a **tab**, not
  spaces: otherwise `missing separator`.

**Remember:** recipes start with a tab.
