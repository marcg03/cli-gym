This machine wipes `/` at every boot and keeps folders that must survive on
`/persist`, bind-mounted into place. The app's settings in `/var/lib/app` are lost
at every boot. Make `/var/lib/app` persistent, keeping its current files.
