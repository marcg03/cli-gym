# Answer: Checksum a file

```c
int size = 0;
unsigned char *data = LoadFileData("note.txt", &size);
unsigned int crc = ComputeCRC32(data, size);
UnloadFileData(data);
```

- `ComputeCRC32(data, size)` returns the number itself.
- `ComputeMD5`, `ComputeSHA1`, `ComputeSHA256` return a pointer to a static
  array of `unsigned int` (4, 5, 8 of them): print each with `%08x`, and
  copy them before the next call.

**Remember:** `LoadFileData(name, &size)` then `ComputeCRC32(data, size)`.
