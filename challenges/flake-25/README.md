# Answer: A working overlay the check rejects

```nix
overlays.default = final: prev: {
  tool = prev.tool // { version = "${prev.tool.version}-patched"; };
  banner = "tool ${final.tool.version}";
};
```

- `nix flake check` wants the overlay's first argument to be called `final`.
  To the language and to nixpkgs the name means nothing: `self: super:` is the
  older convention and does the same.
- It looks no further: calling the second one `prev` is only convention, and
  the overlay is never applied, so a broken body still passes.

**Remember:** flake overlays are written `final: prev:`.
