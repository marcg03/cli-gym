# Answer: Turn hex back into bytes

```sh
xxd -r dump.hex restored.bin
```

- `-r` reverses a dump into bytes; with `-p` it reads plain hex. Edit a dump in a
  text editor, then reverse it: a simple hex editor.

**Remember:** `xxd -r`.
