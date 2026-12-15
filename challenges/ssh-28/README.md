# Answer: Fix a host setting that never applies

```sh
# move the Host * block to the end of ~/.ssh/config
Host prod
    HostName 10.0.4.20
    User deploy

Host build
    HostName 10.0.7.5

Host *
    User root
    ServerAliveInterval 30
```

- ssh reads the config top to bottom and keeps the first value for each
  option; later matches only fill in options still unset. So `Host *` at the
  top overrides everything below it.
- Order of files: command line `-o`, then `~/.ssh/config`, then
  `/etc/ssh/ssh_config`, first value winning again.
- `ssh -G HOST` prints the result without connecting.

**Remember:** In ssh_config the first value found wins: specific hosts first, `Host *` last.
