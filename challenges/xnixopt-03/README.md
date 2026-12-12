# Answer: Fix a removed extraConfig option

```sh
services.journald.settings.Journal.SystemMaxUse = "500M";
```

- Under RFC 42, modules move from free text (`extraConfig`, `config`) to a
  structured `settings` attribute set that mirrors the file's sections. journald
  dropped `extraConfig`; sshd, nginx and xserver still have both or their own
  names.
- The error names the replacement: read the last `error:` line.

**Remember:** RFC 42: `settings.<Section>.<Key>` replaces `extraConfig` text.
