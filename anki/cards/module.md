# The NixOS module system

## what
What is a NixOS module?
---
A file (or function) that returns `{ imports; options; config; }`:
`options` declares settings with types and defaults, `config` sets values,
`imports` pulls in other modules. All modules are merged into one
configuration by `lib.evalModules`.

## eval-modules (medium)
What does `lib.evalModules` do, and what uses it besides NixOS?
---
Takes a list of modules, collects every option declaration and definition,
merges the definitions by type and priority, and returns `config` and
`options`. home-manager, nix-darwin, flake-parts, disko and
`nixosSystem` are all built on it.

## args (medium)
Which arguments does every NixOS module get?
---
`config` (the final configuration), `options` (all declarations), `lib`,
`pkgs` (through `_module.args`), `modulesPath`, plus whatever
`specialArgs` adds, such as `inputs` in flakes. `...` accepts the rest.

## fixpoint (hard)
Why can a module read `config` while also setting it?
---
`config` is the result of the whole evaluation (a fixed point), passed
lazily to every module. It works as long as a value doesn't depend on
itself, which is why `imports` and the top-level shape of a module can't
depend on `config`.

## priorities (medium)
What are the priorities of a plain value, `mkDefault`, `mkForce`, and an
option's default?
---
Lowest number wins: `mkForce` 50, plain 100, `mkDefault` 1000, option
`default` 1500 (`mkOptionDefault`). `mkOverride N` sets any number. Equal
priorities are merged; for single-value types that's a conflict.

## merge (medium)
Two modules set the same option. What happens?
---
Depends on the type: lists concatenate, attribute sets merge per key,
`lines` joins, while `str`, `int`, `bool` must agree (or error with
"conflicting definitions"). `mkBefore`/`mkAfter`/`mkOrder` order list items.

## freeform (hard)
What is `freeformType`?
---
A submodule setting that accepts keys nobody declared, of the given type
(often `(pkgs.formats.json { }).type`). The basis of RFC 42 `settings`
options: free-form config with a few declared, documented options.

## types (medium)
Name common option types.
---
`bool`, `int`, `port`, `str`, `lines`, `path`, `package`, `enum [ ... ]`,
`listOf t`, `attrsOf t`, `nullOr t`, `either a b`, `oneOf [ ... ]`,
`submodule { ... }`, `anything`, `raw`.

## mk-enable (easy)
What does `lib.mkEnableOption "foo"` declare?
---
A `bool` option defaulting to false, described as "Whether to enable foo."
The `enable` of every NixOS service.

## enable-pattern (medium)
Why does a NixOS service have `enable` next to settings that would imply it?
---
Every option always has a value (its default if nobody set it), and
modules don't tell "set" from "default" apart, so a setting can't switch
the feature on by itself. `enable` is the one switch; the settings only
say how. That lets a shared module set the settings everywhere while each
host decides whether to turn it on (`services.foo.enable = true;`).

## assertions (medium)
What is the difference between `assertions` and `warnings`?
---
A failed `assertions` entry (`{ assertion; message; }`) stops the build
with its message. `warnings` (strings) are printed and the build goes on.
Both are NixOS options, not part of evalModules itself.

## removed (hard)
How do NixOS modules handle renamed and removed options?
---
`imports = [ (lib.mkRenamedOptionModule [ old ] [ new ]) ]` forwards with a
warning; `mkRemovedOptionModule [ old ] "why"` errors with the reason;
`mkAliasOptionModule` forwards silently; `mkChangedOptionModule` converts
the value.

## specialargs (hard, react)
`imports = [ inputs.foo.nixosModules.default ]` fails with infinite recursion,
though `inputs` is set with `_module.args`. Why, and the fix?
---
`imports` is resolved before config, and `_module.args` is config. Pass
it with `specialArgs = { inherit inputs; }` to `nixosSystem` instead.

## options-doc (medium)
How do you look up a NixOS option's type, default, and where it is set on your
system?
---
`nixos-option services.openssh.enable` (or `:p` in `nix repl` on your
`nixosConfigurations.HOST.options`), and search.nixos.org/options.
`options.X.definitionsWithLocations` lists the files that set it.
