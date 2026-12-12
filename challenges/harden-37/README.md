# Answer: Lock a service down below 5

```sh
systemd-analyze security app      # the list of what is missing, by weight
systemctl edit app                # for example:
#   [Service]
#   DynamicUser=yes
#   StateDirectory=app
#   PrivateNetwork=yes
#   PrivateDevices=yes
#   ProtectHome=yes
#   ProtectKernelTunables=yes
#   ProtectKernelModules=yes
#   ProtectKernelLogs=yes
#   ProtectControlGroups=yes
#   ProtectClock=yes
#   ProtectHostname=yes
#   RestrictNamespaces=yes
#   RestrictAddressFamilies=AF_UNIX
#   LockPersonality=yes
#   MemoryDenyWriteExecute=yes
#   RestrictRealtime=yes
#   SystemCallArchitectures=native
#   SystemCallFilter=@system-service
#   CapabilityBoundingSet=
systemctl restart app
systemd-analyze security app | tail -1
```

- Work down the list from the heaviest items, restarting and checking the job
  after each step: `DynamicUser=` plus `StateDirectory=` alone drops it a lot.

**Remember:** Read the list, add the heavy settings, check the job still works.
