# Answer: Reach a host through a bastion

```
Host bastion
    HostName 203.0.113.4
    User ops

Host inner
    HostName 10.1.0.9
    ProxyJump bastion
```

- `ProxyJump` (`ssh -J bastion inner` on the command line) runs the second
  ssh through the first, end to end encrypted; your keys never sit on the
  bastion. Chain hops with commas.

**Remember:** `ProxyJump` / `ssh -J`.
