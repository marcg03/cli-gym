# The solved package: tools put its build inputs in the drill's store.
{ pkgs }:
pkgs.python3.withPackages (ps: [ ps.requests ])
