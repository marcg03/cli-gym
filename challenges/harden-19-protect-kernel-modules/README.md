# Answer: Stop a service from loading kernel modules

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   ProtectKernelModules=yes
systemctl restart app
```

- Drops `CAP_SYS_MODULE` and hides `/usr/lib/modules`, so module autoloading
  through the service fails too.

**Remember:** `ProtectKernelModules=yes`.
