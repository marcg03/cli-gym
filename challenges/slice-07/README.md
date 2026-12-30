# Answer: Put a service in a slice inside another

```sh
systemctl edit dump
systemctl restart dump
```

with this in the editor:

```ini
[Service]
Slice=batch-nightly.slice
```

- systemd: the name places the slice. `nightly.slice` would be at the top of the tree,
  outside `batch.slice` and its limits, and `batch/nightly.slice` isn't a valid name.
- A slice's file can't choose its parent either: there is no other setting for it.
- `dump` now has the limits of both `batch-nightly.slice` and `batch.slice`.

**Remember:** `Slice=parent-child.slice`.
