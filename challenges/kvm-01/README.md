# Answer: Find the KVM module a CPU needs

```sh
grep -m1 vendor_id /proc/cpuinfo      # GenuineIntel or AuthenticAMD
grep -cE 'vmx|svm' /proc/cpuinfo      # 0: virtualization off in the firmware (or not passed to this VM)
lsmod | grep kvm
ls -l /dev/kvm                        # what QEMU and libvirt open
echo kvm_intel > out.txt              # GenuineIntel; kvm_amd for AuthenticAMD
```

- KVM is `kvm` plus `kvm_intel` (flag vmx) or `kvm_amd` (flag svm). No flag means
  it's disabled in the BIOS/UEFI setup, or you are in a VM without nested
  virtualization.
- "Could not access KVM kernel module: Permission denied": add yourself to the
  `kvm` group.

**Remember:** `vmx`/`svm` in `/proc/cpuinfo`, then `kvm_intel`/`kvm_amd` and `/dev/kvm`.
