# Answer: Compress data

```c
unsigned char *comp = CompressData(data, size, &packed);
MemFree(comp);
```

- `CompressData(data, size, &outSize)` and `DecompressData(comp, compSize, &outSize)`
  (DEFLATE) return new buffers and write their size through the pointer.
- Free them with `MemFree`, raylib's allocator, not `free`.

**Remember:** `CompressData(data, size, &outSize)`, result freed with `MemFree`.
