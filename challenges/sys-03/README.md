# Answer: See free memory

```sh
free -h
```

- Look at `available`, not `free`: Linux fills unused memory with disk cache and
  gives it back when programs need it.

**Remember:** `free -h`, read `available`.
