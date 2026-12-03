# Answer: Count files in a folder

```c
FilePathList files = LoadDirectoryFiles("assets");
for (unsigned int i = 0; i < files.count; i++)
    if (IsFileExtension(files.paths[i], ".png")) count++;
UnloadDirectoryFiles(files);
```

- `LoadDirectoryFiles(dir)` lists files and folders (no recursion) as
  `files.paths[0 .. files.count - 1]`; `UnloadDirectoryFiles` frees it.
- `IsFileExtension(name, ".png")` includes the dot; `".png;.jpg"` checks several.
- `LoadDirectoryFilesEx(dir, ".png", scanSubdirs)` filters for you.
  `GetFileName`, `GetFileNameWithoutExt`, `GetDirectoryPath` split paths.

**Remember:** `LoadDirectoryFiles` / `UnloadDirectoryFiles`; `IsFileExtension(path, ".png")` with the dot.
