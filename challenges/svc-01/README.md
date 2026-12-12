# Answer: Start a service

```sh
systemctl start greeter
systemctl status greeter
```

- `systemctl start|stop|restart|status name` controls a service now.
- `systemctl enable name` starts it at every boot. It doesn't start it now
  (`enable --now` does both).

**Remember:** `systemctl start name`, then check with `status`.
