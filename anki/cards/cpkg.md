# Packaging C and C++ with stdenv

## stdenv
What is `stdenv`?
---
The standard build environment: a C compiler (wrapped gcc or clang),
binutils, coreutils, make, patch and friends, plus `setup.sh`, which
runs the generic build phases. `stdenv.mkDerivation` builds a derivation
on top of it.

## phases (medium)
In what order do mkDerivation's phases run?
---
unpack, patch, configure, build, check, install, fixup (then
installCheck, dist). Defaults: unpack `src`, apply `patches`, run
`./configure --prefix=$out` if present, `make`, `make check` if `doCheck`,
`make install`, then fixup.

## hooks (medium)
How do you add to a phase without replacing it?
---
`preBuild`, `postBuild`, `preInstall`, `postInstall`... run around the
default phase. A replaced phase (`installPhase = ...`) should still call
`runHook preInstall` and `runHook postInstall`.

## cc-wrapper (medium)
What does the stdenv's `$CC` add to every compile?
---
It's a wrapper (`cc-wrapper`): it adds `-I`/`-L` and rpaths for
`buildInputs`, the hardening flags, `NIX_CFLAGS_COMPILE` and
`NIX_LDFLAGS`, and points at the store's glibc and dynamic linker.
`NIX_DEBUG=1` prints what it runs.

## inputs (medium)
`nativeBuildInputs` vs `buildInputs`?
---
- `nativeBuildInputs`: run at build time on the build machine: pkg-config,
  cmake, meson, ninja, makeWrapper, autoPatchelfHook.
- `buildInputs`: used by the result on the target: libraries such as zlib,
  openssl.
They matter for cross-compiling and for setup hooks.

## propagated (hard)
What are `propagatedBuildInputs`?
---
Inputs that also become inputs of whatever depends on this package, for
example a library whose headers include another library's headers.
Python packages use them for runtime dependencies.

## setup-hooks (hard)
What is a setup hook?
---
A script a package adds to the builds that use it: pkg-config's adds each
input's `lib/pkgconfig` to `PKG_CONFIG_PATH`, cmake's replaces the
configure phase, makeWrapper's provides `wrapProgram`, autoPatchelfHook
patches binaries in fixup.

## hardening (medium)
What does `hardeningDisable` turn off, and when do you need it?
---
The cc-wrapper's security flags: `format` (-Werror=format-security),
`fortify` (-D_FORTIFY_SOURCE: breaks -O0 and sanitizer builds),
`stackprotector`, `pic`, `pie`, `relro`, `bindnow`, `strictoverflow`.
`hardeningDisable = [ "all" ];` for all. `hardeningEnable` adds others.

## fixup (medium)
What does the fixup phase do?
---
Strips binaries (unless `dontStrip`), shrinks rpaths to what's needed
(patchelf), patches shebangs to store paths (`patchShebangs`), moves
docs and man pages into their outputs, and checks the output doesn't
refer to `/build`.

## debug-info (medium)
How do you keep debug info for gdb in a Nix package?
---
`dontStrip = true;` (keeps it in the binary), or `separateDebugInfo =
true;` (a `debug` output found by build ID through `NIX_DEBUG_INFO_DIRS`;
NixOS: `environment.enableDebugInfo = true;`). Add `-g` via
`env.NIX_CFLAGS_COMPILE`.

## sanitizers (medium)
How do you build a package with ASan and UBSan in Nix?
---
Pass `-fsanitize=address,undefined -fno-omit-frame-pointer -g -O1` (in
buildPhase or `env.NIX_CFLAGS_COMPILE` plus `NIX_LDFLAGS`), with
`hardeningDisable = [ "fortify" ];` and `dontStrip = true;` so the reports
have file:line.

## no-usr (medium, react)
A package works elsewhere but fails in Nix with a path under /usr, /lib64 or
/etc. Why, and the fixes?
---
Builds and NixOS have no FHS paths. Point the code at `$out` or an input
(`substituteInPlace ... --replace-fail` in postPatch, `makeFlags`,
`cmakeFlags`), patch prebuilt binaries with `autoPatchelfHook`, or run
FHS software in `buildFHSEnv` / with `programs.nix-ld`.

## clang (hard)
How do you build a package with clang instead of gcc?
---
`clangStdenv.mkDerivation { ... }`, or for an existing package
`pkg.override { stdenv = clangStdenv; }`. `$CC` is then clang;
`llvmPackages_N.stdenv` picks a version.

## callpackage-style (medium)
How is a nixpkgs package file written, and how is it built?
---
`package.nix` is a function of its dependencies:
`{ lib, stdenv, zlib, pkg-config }: stdenv.mkDerivation { ... }`. Build it
with `nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'`,
or `packages.default = pkgs.callPackage ./package.nix { };` in a flake.
