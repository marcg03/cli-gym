## byte-order (medium)
Does xxd show bytes in little-endian order?
---
No: plain xxd shows bytes exactly in file order, grouped two per column
(`0102 0304` for bytes 01 02 03 04) and never reinterprets them. `-g 1`
puts one byte per group. `-e` is the little-endian dump: groups of 4 bytes
(`-g` to change) printed reversed, so `01 02 03 04` shows `04030201`, the
value of a little-endian integer, whatever the host CPU is.

## hexdump-swapped (medium, react)
For the same file, xxd shows `0102 0304` but `hexdump` shows `0201 0403`.
Which is right?
---
Both. Plain `hexdump` and `od -x` print 2-byte words read in the host's byte
order, so on little-endian x86 each pair looks swapped. xxd, `hexdump -C`
and `od -t x1` print single bytes in file order. To read the file's bytes,
use those; to decode numbers, say which order: `xxd -e`, or `od -t u4`
(host order).

## e-blind (hard, react)
`xxd -e` shows `02014241` where you expected the 32-bit value at offset 2.
Why?
---
`-e` doesn't know the format: it cuts the file into fixed groups from the
dump's first byte and reverses each one. A field that doesn't start on a
group boundary straddles two groups, so it comes out mixed with its
neighbours. Start the dump at the field (`-s 2`) and match the group to its
size (`-g 8` for a 64-bit value; `-g` must be a power of two with `-e`). A
short last group is reversed too, and the ASCII column stays in file order.
It always means little-endian (the documented behaviour, not the host's
order).
