# Answer: Fix a crontab line that breaks on %

```
crontab -e
0 2 * * * pg_dump shop > /backup/shop-$(date +\%F).sql
```

- In a crontab, `%` ends the command and the rest becomes its stdin. Escape it
  as `\%`, or move the command into a script.

**Remember:** escape `%` as `\%` in crontab.
