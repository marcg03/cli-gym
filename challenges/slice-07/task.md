`batch.slice` limits all batch work. The service `dump` runs in `system.slice`: move it to
a new slice inside `batch.slice`, whose last part is `nightly`. It must be running
there when you're done, and still go there after a reboot.
