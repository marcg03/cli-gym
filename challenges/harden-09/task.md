The service `app` reads `/etc/app.conf`, which doesn't exist on the machine.
Make `/srv/conf/app.conf` appear there for `app` only, read-only.
