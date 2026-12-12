# Answer: Set the hibernation resume device

```sh
cat /sys/power/resume          # 0:0: none
echo /dev/vda > /sys/power/resume
cat /sys/power/resume          # 253:0: vda's major:minor
```

- Hibernation writes memory to swap and powers off. At the next boot, the initrd
  must find that swap before mounting anything, then load the image back.
- It is set at boot with the kernel parameter `resume=UUID=...` (NixOS:
  `boot.resumeDevice`). With a swap file, add `resume_offset=` too: where the file
  starts on the disk.
- The swap must hold the used memory, and with encrypted swap it must be unlocked
  in the initrd, before the resume.

**Remember:** `resume=` on the kernel command line, `/sys/power/resume` at runtime.
