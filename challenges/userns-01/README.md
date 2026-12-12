# Answer: Be root in a user namespace

```sh
su - alice
unshare -r sleep 1000 &
cat /proc/$!/uid_map          #          0       1000          1
```

- `-r` (`--map-root-user`) makes a user namespace and maps your uid to 0 in it.
  Inside you have every capability, but only over that namespace's objects:
  the machine still sees uid 1000.

**Remember:** `unshare -r`: root inside, yourself outside.
