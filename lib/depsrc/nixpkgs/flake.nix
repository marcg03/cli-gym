{
  description = "A small stand-in for nixpkgs: the real one plus tinyfx and chime";

  inputs.upstream.url = "path:@NIXPKGS@";

  outputs = { self, upstream }: {
    legacyPackages.x86_64-linux =
      upstream.legacyPackages.x86_64-linux.extend (import ./overlay.nix);
  };
}
