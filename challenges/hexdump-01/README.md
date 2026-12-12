# Answer: Dump bytes with hexdump

```sh
hexdump -C blob.bin > out.txt
```

- Without `-C`, hexdump prints 16-bit words in the machine's byte order, which
  reads backwards on x86. `-C` shows bytes in order with text, like xxd. A `*`
  line means repeated lines.

**Remember:** `hexdump -C`.
