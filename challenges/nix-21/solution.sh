sed -i '1c #!/usr/bin/env nix-shell\n#! nix-shell -i python3 -p "python3.withPackages (ps: [ ps.pyyaml ])"' hosts.py
