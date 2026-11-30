# Answer: Pack a folder into an archive

```sh
tar -cf site.tar site
```

- `-c` creates an archive, `-f` names the archive file and must come right
  before it. Then the files and folders to pack, folders with all they hold.
- `-v` lists each file as it goes.

**Remember:** `tar -cf archive.tar files...`.
