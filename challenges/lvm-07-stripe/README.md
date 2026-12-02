# Answer: Stripe a logical volume

```sh
lvcreate -i 2 -L 400M -n fast data
lvs -o +stripes,stripe_size data
lvs -o +devices data/fast
```

- `-i 2` writes blocks in turn to 2 disks, like RAID 0: faster, but losing one disk
  loses the volume. `-I` sets the stripe size.
- `-m 1` would mirror instead (RAID 1).

**Remember:** `lvcreate -i number_of_disks`.
