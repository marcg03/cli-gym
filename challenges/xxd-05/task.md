`events.dat` starts with a 16-byte header: the 4-byte magic `EVT1`, a
4-byte version, then the number of records as an unsigned 32-bit
little-endian integer at offset 8. Save that number, in decimal, to
`out.txt`.
