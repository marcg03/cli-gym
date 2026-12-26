# Answer: Unpack a library's release

```sh
tar -xf "$(nix build --inputs-from ./app nixpkgs#chime.src --no-link --print-out-paths)"
```

- `src` is whatever the fetcher made. `fetchFromGitHub` and the like unpack the download and give a folder (always named `...-source`); `fetchurl` gives the file as it is, here `...-chime-2.3.tar.gz`. The build unpacks it in its first phase.
- `tar -xf` finds out the compression by itself. Your copy is writable, the store's isn't.

**Remember:** `.src` is a folder from `fetchFromGitHub`, an archive from `fetchurl`: then `tar -xf` it.
