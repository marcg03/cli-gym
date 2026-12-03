# Nixpkgs machinery: fixed points, overlays, callPackage, overrides

## fixpoint (medium)
What is a fixed point in nixpkgs, and why does it work in Nix?
---
A set defined as a function of its own final value: `fix (self: { ... })`,
where `fix = f: let x = f x; in x`. It works because Nix is lazy: values
are computed on demand, so the set can refer to itself as long as no value
needs itself to be computed.

## pkgs-fixpoint (medium)
How is the nixpkgs package set itself built?
---
As one big fixed point: every package file is called with the final set,
then the overlays are layered on with `lib.extends`. That is why an overlay
that changes `openssl` changes every package that uses it.

## overlay
What is an overlay?
---
A function `final: prev: { ... }` that changes or adds attributes of a
fixed-point set. `prev` is the set before it, `final` the finished set
after every overlay. Applied with `import <nixpkgs> { overlays = [ ... ]; }`
or `nixpkgs.overlays` in NixOS.

## final-prev (medium, react)
In an overlay, when do you use `prev` and when `final`?
---
`prev.x` to change `x` itself (`final.x` would be the result of your own
definition: infinite recursion). `final` for everything you depend on, so
later overlays still reach it.

## compose (hard)
How do you turn a list of overlays into one?
---
`lib.composeManyExtensions [ a b c ]` (and `lib.composeExtensions a b` for
two). Order matters: each one's `prev` includes the ones before it.

## callpackage
What does `callPackage ./foo.nix { }` do?
---
Reads foo.nix's function arguments, passes the attributes of the same
name from the package set (plus any you give in `{ }`, which win), and adds
`.override` to the result.

## override
What is the difference between `.override` and `.overrideAttrs`?
---
- `.override { ... }`: changes the arguments of the package function
  (dependencies, `withFoo` flags). From `callPackage`.
- `.overrideAttrs (old: { ... })`: changes the attributes given to
  `mkDerivation` (version, src, patches, doCheck).

## override-derivation (hard)
What is `overrideDerivation`, and should you use it?
---
It changes the attributes of the final `derivation` call, after
`mkDerivation` has processed them. Deprecated: it runs evaluation twice
and misses what mkDerivation computes. Use `overrideAttrs`.

## final-attrs (hard)
Why do new nixpkgs packages use `mkDerivation (finalAttrs: { ... })` instead
of `rec { }`?
---
`finalAttrs` is the attribute set after any `overrideAttrs`, so a changed
`version` reaches `src`'s URL and everything else that reads it. With
`rec`, values are fixed before the override.

## make-overridable (hard)
What does `lib.makeOverridable` do?
---
`lib.makeOverridable f args` calls `f args` and adds `.override`, which
calls `f` again with changed arguments. `callPackage` uses it.

## scope (hard)
What do `lib.makeScope` and `newScope` give you?
---
A package set of your own, such as `python3Packages`: its `callPackage`
looks in the set first, then in pkgs, and it has `overrideScope` (an
overlay for that set only). `lib.makeScope pkgs.newScope (self: { ... })`.

## extend (medium)
What does `.extend` do on `pkgs`, `lib`, or a `makeExtensible` set?
---
Applies an overlay and returns the new set: `pkgs.extend (final: prev: {
... })`. The original is unchanged. `lib.makeExtensible` is what gives a
set its `extend`.

## passthru (medium)
What is `passthru` in a derivation?
---
Attributes kept on the Nix value but not passed to the builder, so they
don't change the hash: `tests`, `updateScript`, a `withPlugins` function.
