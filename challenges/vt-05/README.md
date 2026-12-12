# Answer: Find the serial console's getty

```sh
tty                                         # /dev/ttyS0
systemctl list-units 'serial-getty@*'       # serial-getty@ttyS0.service
```

- systemd starts `serial-getty@DEV.service` for the kernel's serial console
  (`console=ttyS0`). VMs and boards often have no VT at all.

**Remember:** `serial-getty@ttyS0.service`.
