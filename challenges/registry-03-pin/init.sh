cd tools
git init -q
git add flake.nix
git -c user.name=gym -c user.email=gym@example.org commit -qm 'tools 1.0'
cd ..
nix registry add tools "git+file://$PWD/tools"
