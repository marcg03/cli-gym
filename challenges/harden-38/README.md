# Answer: Find a file a service left in its /tmp

```sh
systemctl show -p PrivateTmp app      # yes: app has its own /tmp
cp /tmp/systemd-private-*-app.service-*/tmp/report.txt /root/
# or, through its mount namespace:
nsenter -t "$(systemctl show -p MainPID --value app)" -m cat /tmp/report.txt > /root/report.txt
```

- A `PrivateTmp=yes` service's `/tmp` lives on the machine in
  `/tmp/systemd-private-<boot id>-<unit>-<random>/tmp`, deleted at stop.

**Remember:** PrivateTmp files are in `/tmp/systemd-private-*-UNIT-*/tmp`.
