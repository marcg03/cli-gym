# Answer: Watch a command's output change

```sh
watch -n 2 -d ls -l
```

- The size and time of app.log change at each update, so `-d` highlights
  them.
- watch reruns a command full screen: `-n` interval (default 2), `-d`
  highlights changes, `-t` hides the header. Quote commands with pipes:
  `watch 'ps aux | grep x'`.

**Remember:** `watch -n 2 -d 'cmd'`.
