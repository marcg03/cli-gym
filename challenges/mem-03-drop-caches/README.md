# Answer: Empty the page cache

```sh
sync                                  # write dirty pages first: only clean ones are dropped
echo 1 > /proc/sys/vm/drop_caches     # 1 page cache, 2 dentries and inodes, 3 both
free -h
```

- Only for tests, such as measuring a cold-cache read. On a running system it makes
  everything slower until the cache fills again.

**Remember:** `sync; echo 1 > /proc/sys/vm/drop_caches`.
