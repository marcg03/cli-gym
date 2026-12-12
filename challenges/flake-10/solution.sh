sed -i 's|version = "unknown";|version = self.shortRev or "dirty";|' site/flake.nix
git -C site -c user.name=gym -c user.email=gym@localhost commit -qam 'Stamp the version'
