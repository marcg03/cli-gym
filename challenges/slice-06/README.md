# Answer: Find a nested slice in the cgroup tree

```sh
echo /sys/fs/cgroup$(systemctl show -p ControlGroup --value shop-data-main.slice) > out.txt
```

It is `/sys/fs/cgroup/shop.slice/shop-data.slice/shop-data-main.slice`.

- systemd: in a slice's name, each dash is one level down. The name spells the whole
  path, so `shop-data.slice` is always inside `shop.slice`, and the parents are
  created too.
- Kernel: to it these are nested folders, and a dash means nothing.

**Remember:** `a-b.slice` is inside `a.slice`.
