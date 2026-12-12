# Answer: Copy part of a file with dd

```sh
dd if=blob.bin of=part.bin bs=1 skip=100 count=100
```

- dd takes `key=value` operands, not dashed options: `if=`, `of=`, `bs=`, `skip=`
  (input blocks to skip), `seek=` (output blocks), `count=`, `conv=`,
  `status=`.
- `head -c` and `tail -c` do the same with options: `tail -c +101 blob.bin |
  head -c 100`. find (`-name`, `-newer`) uses single-dash words, and `tar xzf`
  and `ps aux` take old dashless letters.

**Remember:** dd: `if= of= bs= skip= count=`, no dashes.
