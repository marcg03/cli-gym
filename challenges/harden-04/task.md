The service `app` runs as the user `appuser` with a read-only file system. Have
systemd create `/var/lib/app` for it, owned by `appuser` and writable by it, with
the setting meant for a service's persistent state.
