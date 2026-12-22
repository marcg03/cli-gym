# Early boot: from reset to the kernel

## reset-vector (medium)
Where does a CPU fetch its first instruction after reset?
---
From an address set by the hardware, the reset vector. On classic x86 it is
`0xfffffff0`, 16 bytes below 4 GiB, where the board maps the firmware flash:
just room for a jump into the rest of the firmware. On ARM the address
depends on the chip and usually points into a boot ROM on the SoC.

Nothing is loaded or searched for first: the code is already readable there.

## dram-at-reset (medium)
Why can't the first firmware code use RAM right after power on?
---
DRAM doesn't work until its memory controller is set up: frequency and
timings are chosen (on DIMMs, read from the module's SPD chip), then the
signal delays are trained. So the first code runs in place from ROM or
flash, or from on-chip memory, and one of the firmware's first big jobs is
to bring DRAM up.

## training (hard)
What is DRAM training?
---
The firmware tries signal delays on each memory channel and keeps those
where reads and writes come back correct. At these speeds the right delays
depend on the board's wiring and the installed modules, so they are measured
on the machine, not hard-coded. All done by firmware, before any kernel.

## before-dram (medium)
DRAM isn't up yet. Where does the firmware keep its stack and variables?
---
- x86 (Intel, AMD before Zen): in the CPU's own cache, set up to act as
  memory. This is Cache-as-RAM (CAR).
- ARM SoCs: in a small SRAM on the chip, which works without training.

With a stack, the code can be C instead of register-only assembly. Once DRAM
works, the firmware moves there.

## stages (hard)
Why is early firmware split into stages (coreboot's bootblock, romstage and
ramstage; U-Boot's SPL, then U-Boot proper)?
---
The first stage must fit in the little memory that works at reset (cache or
SRAM). It or the next one brings up DRAM, and only then is there room to load
the big stage, which sets up devices and finds the OS. In coreboot the
romstage initializes DRAM; in U-Boot the SPL does.

## amd-psp (hard)
What is different about DRAM setup on AMD Zen?
---
The x86 cores don't do it. The PSP, a small ARM processor on the same chip,
starts first from its own boot ROM, trains DRAM, unpacks the BIOS image from
flash into it, and only then releases the x86 cores from reset. So their very
first instruction already comes from DRAM, and Cache-as-RAM isn't used.

## devicetree (medium)
Is the device tree code that runs at boot?
---
No, it is data: a tree of nodes and properties describing the hardware
(memory ranges, devices, addresses, interrupts), compiled into a binary blob
(`.dtb`). The bootloader passes its address to the kernel, which reads it to
know what is there and which drivers to bind. Firmware such as U-Boot may
read one too, but the CPU never executes it.

## hardware-description (medium)
What tells the kernel which hardware exists, on ARM and on x86?
---
- Most ARM boards: the device tree.
- x86 PCs: ACPI tables, written by the firmware.
- ARM servers that boot through UEFI: often ACPI too.

These cover what can't be discovered. Devices on PCI and USB are found by
asking the bus, on both.

## memory-map (medium)
How does the kernel learn which physical addresses are usable RAM?
---
From a map the firmware or bootloader hands over; it doesn't probe.

- x86: the E820 table, named after the BIOS call that returns it. On UEFI the
  kernel's EFI stub converts the UEFI memory map into the same E820 format.
- ARM: the device tree's `memory` nodes, or the UEFI memory map.

`dmesg | grep -i e820` shows it on x86; `sudo cat /proc/iomem` shows the
result on both (without root the addresses are all zeros).

## kernel-dram (medium)
Does the Linux kernel initialize DRAM when it starts?
---
No. The firmware did it earlier: the kernel image itself was already loaded
into RAM. The arm64 boot protocol says so outright: the boot loader must find
and initialize all the RAM the kernel will use. The kernel takes the memory
map, then builds its own allocators and page tables on top.
