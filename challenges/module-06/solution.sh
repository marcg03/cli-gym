printf '{ lib, ... }:\n{\n  timeZone = lib.mkForce "UTC";\n}\n' > vps.nix
