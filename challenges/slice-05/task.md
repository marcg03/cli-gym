The services `report` and `backup` run in `batch.slice`. Limit them to 200 MiB of
memory together, not each, now and after a reboot.
