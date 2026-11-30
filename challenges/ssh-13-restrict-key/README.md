# Answer: Restrict an authorized key

```
restrict,from="10.0.0.0/8",command="/usr/local/bin/backup" ssh-ed25519 AAAA... ci
```

- Options go before the key, comma separated, no spaces. `restrict` turns off
  forwarding, pty and X11 at once; `from=` limits source addresses; `command=`
  forces one command whatever the client asks.

**Remember:** options before the key: `restrict,from="...",command="..."`.
