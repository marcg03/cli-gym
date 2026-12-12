# Answer: Read a user namespace's uid map

```sh
cat /proc/$(pgrep -fx 'sleep infinity')/uid_map    #  0  100000  65536
echo $((100000 + 1000)) > out.txt
```

- Each line of `uid_map` is `INSIDE OUTSIDE COUNT`: uids INSIDE to
  INSIDE+COUNT-1 are OUTSIDE to OUTSIDE+COUNT-1 on the machine. Rootless
  containers map 0..65535 onto a range from `/etc/subuid` this way.

**Remember:** `uid_map` lines: inside, outside, count.
