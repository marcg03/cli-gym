# Answer: A build that asks for a file by hand

```sh
nix store add --mode flat --name vendor-sdk-2.1.tar.gz downloads/vsdk-2.1-linux-x64.tar.gz
```

- The derivation is fixed-output: its store path depends only on its name and the expected hash. Once a path with that name and content is in the store, it is valid, so the build has nothing to do.
- `--mode flat` hashes the file's bytes, like `sha256sum` (the default, `nar`, hashes a serialised archive and gives another path). `--name` sets the store name; the download is called differently, and the name is part of the path. Copying the file to `vendor-sdk-2.1.tar.gz` first works too.
- The legacy commands in the message do the same: `nix-store --add-fixed sha256 FILE` (name taken from the file) or `nix-prefetch-url file:///...`; `nix store prefetch-file file:///...` is the new-CLI form of the latter.
- The 2.0 file has another hash: adding it gives a path the build doesn't want.
- In nixpkgs, `requireFile { name; url; sha256; }` builds exactly this, for software whose licence forbids redistribution (Oracle JDK, some fonts and SDKs).
- Userspace: the Nix daemon/store.

**Remember:** A fixed-output path (nixpkgs' `requireFile`) is satisfied by adding the exact file to the store yourself: same name, same flat sha256, and Nix never runs the builder.
