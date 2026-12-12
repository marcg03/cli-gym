# Answer: Run a command in a container folder

```sh
systemd-nspawn -q -P -D /srv/ct "$@"
```

- nspawn is systemd's container tool: a chroot done right, with mount, PID,
  UTS and IPC namespaces (the network is shared unless asked), a fresh `/dev`
  and `/proc`, and the hostname from the folder name.
- `-P` (`--pipe`) passes stdin, stdout and stderr straight through, for
  scripts; without a terminal nspawn otherwise relays output through a pty.
- The folder must look like an OS (an `os-release` file). `-b` boots its init
  instead of running a command.

**Remember:** `systemd-nspawn -D DIR cmd`.
