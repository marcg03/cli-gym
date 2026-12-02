# Answer: Read what a module is for

```sh
modinfo veth               # description, author, license, depends, parameters
modinfo -F description veth > out.txt
```

**Remember:** `modinfo name`.
