`/tmp/helpers` now triples instead of doubling, but `nix eval .#answer`
still gives 42. Update that input and record the lock change as a commit of
its own, whose message is Nix's summary of what changed in the lock.
