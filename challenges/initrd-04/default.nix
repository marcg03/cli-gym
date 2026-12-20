{
  title = "Find the running kernel's initrd";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  prereqs = [ "zstd" "cpio" ];
  # A Fedora-style /boot (NixOS keeps its initrds in the store): one initrd per
  # installed kernel, named after its version, plus the rescue image, each with
  # a different number of modules. Only the running kernel's one is right.
  machine = { pkgs, config, ... }:
    let
      running = config.boot.kernelPackages.kernel.modDirVersion;
      mods = [
        "drivers/ata/ahci" "drivers/ata/libahci" "drivers/ata/libata" "drivers/scsi/sd_mod"
        "drivers/nvme/host/nvme" "drivers/nvme/host/nvme-core" "drivers/block/virtio_blk"
        "drivers/virtio/virtio_pci" "drivers/md/dm-mod" "drivers/md/dm-crypt" "drivers/md/raid1"
        "drivers/md/md-mod" "fs/ext4/ext4" "fs/jbd2/jbd2" "fs/mbcache" "fs/xfs/xfs"
        "fs/btrfs/btrfs" "lib/libcrc32c" "crypto/xts" "crypto/aes_generic" "drivers/usb/host/xhci-pci"
        "drivers/usb/host/xhci-hcd" "drivers/usb/storage/usb-storage" "drivers/hid/usbhid/usbhid"
        "drivers/hid/hid-generic" "drivers/input/keyboard/atkbd" "drivers/mmc/host/sdhci-pci"
        "drivers/mmc/host/sdhci" "drivers/mmc/core/mmc_block" "fs/fat/vfat" "fs/fat/fat"
        "fs/nls/nls_cp437" "fs/nls/nls_iso8859-1" "fs/overlayfs/overlay" "fs/squashfs/squashfs"
        "fs/isofs/isofs" "drivers/net/virtio_net" "drivers/net/ethernet/intel/e1000e/e1000e"
        "drivers/scsi/virtio_scsi" "drivers/scsi/sr_mod"
      ];
      image = name: n: ''
        root=$TMPDIR/${name}
        mkdir -p $root/usr/bin $root/etc
        echo '#!/bin/sh' > $root/usr/bin/sh
        ln -s usr/lib/systemd/systemd $root/init
        for m in ${toString (pkgs.lib.take n mods)}; do
          mkdir -p $root/usr/lib/modules/${name}/kernel/$(dirname $m)
          echo $m > $root/usr/lib/modules/${name}/kernel/$m.ko.xz
        done
        find $root -exec touch -h -d @0 {} +
        # Early archive first, uncompressed: CPU microcode, as dracut makes it.
        (cd $TMPDIR/early && find . | sort | cpio -o -H newc --quiet --reproducible) \
          > $out/initramfs-${name}.img
        (cd $root && find . | sort | cpio -o -H newc --quiet --reproducible | zstd -q -19) \
          >> $out/initramfs-${name}.img
        echo vmlinuz > $out/vmlinuz-${name}
      '';
      boot = pkgs.runCommand "fedora-boot" { nativeBuildInputs = [ pkgs.cpio pkgs.zstd ]; } ''
        mkdir $out
        mkdir -p $TMPDIR/early/kernel/x86/microcode
        printf 'microcode %04d\n' $(seq 2000) > $TMPDIR/early/kernel/x86/microcode/GenuineIntel.bin
        find $TMPDIR/early -exec touch -h -d @0 {} +
        ${image "6.17.9-300.fc43.x86_64" 21}
        ${image running 23}
        ${image "6.19.3-200.fc43.x86_64" 25}
        ${image "0-rescue-4f2a9c1e7b3d4e5f8a6b0c2d1e9f7a3b" 40}
      '';
    in {
      environment.systemPackages = with pkgs; [ cpio zstd dracut _3cpio ];
      systemd.services.gym-files = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        serviceConfig.Type = "oneshot";
        script = "mkdir -p /boot /lib/modules/${running} && cp ${boot}/* /boot/ && chmod u+w /boot/*";
      };
    };
}
