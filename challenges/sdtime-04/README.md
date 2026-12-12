# Answer: Write a calendar expression

```sh
systemd-analyze calendar 'Mon..Fri 08,18:00'
```

- Normalized: `Mon..Fri *-*-* 08,18:00:00`. The list goes in the hour field.
  `Mon,Tue,Wed,Thu,Fri` becomes `Mon..Fri`.

**Remember:** lists go in one field: `08,18:00`.
