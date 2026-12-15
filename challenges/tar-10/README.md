# Answer: Read one file from an archive without unpacking

```sh
tar -xOf backup.tar backup/etc/app.conf > out.txt
```

- `-O` (`--to-stdout`) writes members to standard output instead of files;
  several members are simply concatenated.

**Remember:** `tar -xO`: extract to stdout.
