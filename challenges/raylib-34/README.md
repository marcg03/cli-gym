# Answer: Read a text file

```c
char *note = LoadFileText("note.txt");
...
UnloadFileText(note);
```

- `LoadFileText` returns a NUL-terminated copy of the file; `LoadFileData(name, &size)`
  returns raw bytes and their count.
- Each has its own unload: `UnloadFileText`, `UnloadFileData`. Their
  counterparts write: `SaveFileText`, `SaveFileData`.
- Both return NULL if the file can't be read.

**Remember:** `LoadFileText` / `UnloadFileText`; `LoadFileData(name, &size)` / `UnloadFileData`.
