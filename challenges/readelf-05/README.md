# Answer: Read where a program looks for libraries

```sh
readelf -d app | sed -n 's/.*Library runpath: \[\(.*\)\]/\1/p' > out.txt
readelf -d app | grep -E 'NEEDED|RUNPATH|RPATH'
```

- The dynamic section lists the libraries a program needs (NEEDED) and where
  to look (RUNPATH, or the older RPATH). On Nix every program carries store
  paths here.

**Remember:** `readelf -d`: NEEDED, RUNPATH.
