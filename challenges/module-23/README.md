# Answer: Declare a package option

```nix
options.app.package = lib.mkPackageOption pkgs "hello" { };
```

- It makes the usual `package` option: type package, default `pkgs.hello`,
  and a description and docs example written for you. Most NixOS services
  have one (`services.nginx.package`).
- A path: `lib.mkPackageOption pkgs [ "python3Packages" "requests" ] { }`.

**Remember:** `lib.mkPackageOption pkgs "name" { }`.
