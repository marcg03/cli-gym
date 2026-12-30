A colleague moved the service `report` to `batch.slice` with a drop-in file and reloaded
systemd. But its processes are still under `system.slice`. Get the running service into
`batch.slice`.
