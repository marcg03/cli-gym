# Answer: Options and config in one module

```nix
{ lib, config, ... }:
{
  options.gitUser = lib.mkOption { type = lib.types.str; };

  config = {
    gitUser = "marcg";
    gitConfig = "...";
  };
}
```

- A module without `options` may set things at the top level: that is shorthand
  for `config`. As soon as it has `options`, everything else must go under
  `config`, or it fails with "unsupported attribute ... This is caused by
  introducing a top-level `config' or `options' attribute".
- `imports` stays at the top level either way.

**Remember:** a module with `options` puts the rest under `config`.
