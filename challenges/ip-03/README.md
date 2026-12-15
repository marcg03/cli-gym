# Answer: Ask the kernel which route a packet takes

```sh
ip route get 172.20.1.1 > out.txt
```

- Reading `ip route` yourself is error-prone: the kernel takes the longest
  matching prefix (here 172.20.0.0/16 beats 172.16.0.0/12), then metrics,
  then policy rules. `ip route get` runs the real lookup.
- `from ADDR`, `iif IF`, `oif IF`, `mark N` describe the packet in more
  detail. `src` in the answer is the source address it would use.

**Remember:** `ip route get ADDRESS` asks the kernel which route it would use.
