# Answer: Make a volume group

```sh
vgcreate data /dev/vda /dev/vdb
vgs           # data  2 PVs, ~248M free
vgextend data /dev/vdc     # add a disk later
```

**Remember:** `vgcreate name pv...`.
