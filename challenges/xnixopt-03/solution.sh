sed -i "/services.journald.extraConfig/,/'';/c\\  services.journald.settings.Journal.SystemMaxUse = \"500M\";" configuration.nix
