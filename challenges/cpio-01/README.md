# Answer: List a cpio archive

```sh
cpio -t < backup.cpio > out.txt
```

- cpio reads the archive on stdin, never as a file argument: `cpio -t
  backup.cpio` treats `backup.cpio` as a pattern and waits on the terminal
  (`-F backup.cpio` names the file instead).
- `-tv` lists like `ls -l`. The block count goes to stderr.

**Remember:** `cpio -t < archive.cpio`: the archive comes on stdin.
