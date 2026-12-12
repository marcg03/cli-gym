# Builds ledger/ as an out-of-tree module for the VM's kernel.
{ stdenv, kernel, kernelModuleMakeFlags }:
stdenv.mkDerivation {
  name = "ledger-${kernel.version}";
  src = ./ledger;
  nativeBuildInputs = kernel.moduleBuildDependencies;
  makeFlags = kernelModuleMakeFlags ++ [
    "-C" "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
    "M=$(PWD)"
  ];
  buildFlags = [ "modules" ];
  installPhase = ''
    install -D ledger.ko $out/lib/modules/${kernel.modDirVersion}/extra/ledger.ko
  '';
}
