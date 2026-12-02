# Answer: Read a variable whose name is in another

```sh
. ./vars.sh; v=$(cat which.txt); echo "${!v}" > out.txt
```

- `${!name}` expands the variable named by `name`'s value. `${!PREFIX*}` lists
  variable names starting with PREFIX.

**Remember:** `${!name}` indirect; `${!PRE*}` names.
