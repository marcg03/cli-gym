# Answer: Encode Base64

```c
int length = 0;
char *encoded = EncodeDataBase64((const unsigned char *)"raylib", 6, &length);
...
MemFree(encoded);
```

- `EncodeDataBase64(data, size, &outSize)` takes bytes, returns a
  NUL-terminated string; `DecodeDataBase64(text, &outSize)` returns bytes.
- Both allocate: `MemFree` the result.

**Remember:** `EncodeDataBase64(bytes, size, &outLen)` / `DecodeDataBase64(text, &outLen)`, then `MemFree`.
