# NixOS option names that differ

## switch
Which NixOS modules switch on with something other than `enable`?
---
`nix.gc.automatic` and `nix.optimise.automatic`. Most others use `enable`:
`services.fstrim.enable`, `system.autoUpgrade.enable`,
`services.zfs.autoScrub.enable`, `services.btrfs.autoScrub.enable`.
`nix.gc.enable` fails: "The option ... does not exist".

## schedule
How do NixOS modules name their schedule?
---
`dates`: `nix.gc`, `nix.optimise`, `system.autoUpgrade`. `interval`:
`services.fstrim`, `services.zfs.autoScrub`, `services.btrfs.autoScrub`.
`startAt`: any `systemd.services.<name>` (makes a timer). Raw
`systemd.timers.<name>.timerConfig.OnCalendar` underneath them all. All take
systemd calendar syntax.

## settings
`settings` vs `extraConfig` vs `config`?
---
RFC 42 style `settings`: a structured attribute set written to the file
(`services.openssh.settings.PermitRootLogin`,
`services.journald.settings.Journal.SystemMaxUse`). `extraConfig`: raw text
appended (`services.openssh.extraConfig`, journald's was removed). `config`:
the whole file as text (`services.nginx.config`, `services.xserver.config`).

## package
Pick the package a module uses?
---
`programs.git.package = pkgs.gitFull;`, `services.openssh.package`; built with
`mkPackageOption`. Not every module has one. Options that take a list of
packages are `environment.systemPackages`, `fonts.packages`,
`services.udev.packages`.

## firewall (medium)
Open a service's port in NixOS: two ways?
---
`networking.firewall.allowedTCPPorts = [ 22 ];`, or the module's own
`openFirewall = true;` (`services.openssh.openFirewall`, defaults to true for
sshd). Not every module has `openFirewall`.

## renamed (medium, react)
A config that used to work now warns or fails on an option. How do you know the
new name?
---
`mkRenamedOptionModule` keeps the old name working with a warning ("The option
`boot.cleanTmpDir' ... has been renamed to `boot.tmp.cleanOnBoot'").
`mkRemovedOptionModule` fails with a message saying what to use instead
(journald `extraConfig` → `settings.Journal`). Read the last `error:` line.
