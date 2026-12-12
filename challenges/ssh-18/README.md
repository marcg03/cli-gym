# Answer: Use your keys from a server

```sh
eval "$(ssh-agent)"; ssh-add
ssh -A ops@localhost 'ssh-add -l'
```

- `-A` (`ForwardAgent yes`) lets the server use your agent, so you can hop on
  or `git pull` from there without copying keys. Root on that server can use
  it while you are logged in: prefer `ProxyJump` when you only pass through.

**Remember:** `ssh -A`; prefer `-J` to hop.
