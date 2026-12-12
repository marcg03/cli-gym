# Answer: Disassemble in Intel syntax

```sh
objdump -d -M intel add.o > out.txt
```

- objdump defaults to AT&T syntax (`mov %esi,%eax`, source first). `-M intel`
  gives Intel syntax (`mov eax,esi`, destination first), used by most docs.

**Remember:** `objdump -M intel`.
