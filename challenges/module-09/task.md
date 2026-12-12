In `nebula.nix`, every host should also set `lighthouses = [ "10.200.0.1" ]`,
while the lighthouse-only part stays as it is. Keep it one `config =`, using
`lib.mkMerge`.
