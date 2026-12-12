# Answer: Pad numbers to the same width

```sh
seq -w 1 120 > out.txt
```

- `-w` pads with zeros to the widest number, so names sort right: `file-007`.
  `-f '%03g'` sets a format.

**Remember:** `seq -w`.
