# Answer: List what's in an archive

```sh
tar -tf backup.tar > out.txt
```

- `-t` lists the contents. With `-v` it shows sizes, owners and dates like
  `ls -l`.
- Always list an unknown archive before unpacking it, to see where its files go.

**Remember:** `tar -tf archive.tar`.
