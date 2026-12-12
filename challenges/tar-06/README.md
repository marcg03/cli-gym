# Answer: Unpack into another folder

```sh
mkdir restore
tar -xzf site.tar.gz -C restore
```

- `-C dir` changes into dir before extracting. The folder must exist.
- With `-c`, `-C` picks where paths are taken from: `tar -czf a.tgz -C /srv site`.

**Remember:** `tar -xf archive -C dir`.
