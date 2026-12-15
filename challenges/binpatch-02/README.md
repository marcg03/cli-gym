# Answer: Make a check always pass by patching one byte

```sh
objdump -d gate | grep -A8 '<main>:'    # call check_license; test %eax,%eax; je ...
# je is 0x74, jne is 0x75; file offset of that byte = its address here (PIE)
printf '\x75' | dd of=gate bs=1 seek=$((0x11a7)) conv=notrunc
```

- `if (check_license(key))` compiles to `call`, `test %eax,%eax`, then a
  short conditional jump to the `denied` branch: `je` (opcode `0x74`) when the
  result is 0. Turning it into `jne` (`0x75`) inverts the branch. `0x90` (nop)
  twice would remove the jump.
- Write in place with `dd ... conv=notrunc` (without it `dd` truncates the
  file) or `xxd gate > gate.hex`, edit, `xxd -r gate.hex gate`.
- In a PIE like this one, address and file offset coincide for the code
  segment; otherwise convert with the program headers first.
- Signed binaries (and Nix store paths, by their hash) stop matching after a
  patch: that's how tampering is detected.

**Remember:** Find the conditional jump after the check, flip `je` (0x74) and `jne` (0x75) with `dd conv=notrunc`.
