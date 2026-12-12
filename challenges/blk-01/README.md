# Answer: Change a disk's I/O scheduler

```sh
cat /sys/block/vda/queue/scheduler      # [none] mq-deadline kyber: [ ] is the current one
echo bfq > /sys/block/vda/queue/scheduler
```

- `none` suits fast NVMe, `mq-deadline` SSDs and servers, `bfq` interactive desktops
  on slow disks. The kernel loads the scheduler's module on demand.
- For good: a udev rule, `ACTION=="add", KERNEL=="vda", ATTR{queue/scheduler}="bfq"`.
- `/sys/block/<disk>/queue/` holds the other knobs: `rotational`, `read_ahead_kb`,
  `nr_requests`.

**Remember:** `/sys/block/<disk>/queue/scheduler`.
