# Answer: Make an EFI system partition

```sh
sgdisk -n 1:0:+100M -t 1:ef00 -n 2:0:0 /dev/vda
sgdisk -p /dev/vda
```

In fdisk: `g`, `n` with last sector `+100M`, `t` then type `1` (EFI System),
`n` with the defaults, `w`.

- The EFI system partition (ESP) holds the bootloader: FAT32 (`mkfs.vfat -F 32`),
  mounted at `/boot` or `/boot/efi`. The firmware finds it by its type GUID.
- `sgdisk` codes: `ef00` ESP, `8300` Linux filesystem, `8200` swap, `8e00` LVM,
  `ef02` BIOS boot (GRUB on BIOS with GPT).

**Remember:** `sgdisk -n num:start:end -t num:code`.
