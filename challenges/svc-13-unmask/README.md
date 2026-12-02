# Answer: Start a masked service

```sh
systemctl unmask lockd
systemctl start lockd
```

- Starting a masked unit fails with `Unit lockd.service is masked`. Unmask it
  first.

**Remember:** masked? `unmask`, then start.
