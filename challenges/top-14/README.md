# Answer: Tell reserved memory from used memory

```sh
top -b -n 1 -o RES | awk '$1 ~ /^[0-9]+$/ {print $1; exit}' > out.txt
```

- VIRT is all the address space a process has mapped, used or not: mapper
  mapped 2 GiB and touched none of it. RES (resident) is what sits in RAM
  now; the kernel only gives a page RAM on first touch.
- So look at RES or %MEM. ps calls them VSZ and RSS.
- SHR is the part of RES that could be shared (library code, shared
  mappings), counted in full in every process that maps it.

**Remember:** RES = in RAM; VIRT = reserved.
