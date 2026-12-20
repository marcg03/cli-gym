{
  title = "Find what the kernel runs first";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  prereqs = [ "zstd" "cpio" ];
  # Like a real Intel machine: NixOS prepends the CPU microcode to the initrd
  # as an uncompressed early cpio archive, before the compressed main one.
  machine = { pkgs, lib, ... }: {
    hardware.cpu.intel.updateMicrocode = true;
    nixpkgs.config.allowUnfreePredicate = p: lib.getName p == "microcode-intel";
    environment.systemPackages = with pkgs; [ cpio zstd dracut _3cpio ];
  };
}
