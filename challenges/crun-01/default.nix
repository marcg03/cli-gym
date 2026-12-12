{
  title = "Make an OCI bundle's config";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.crun p.jq ];
  machine = { pkgs, ... }: {
    imports = [ (import ../../lib/rootfs.nix { path = "/root/bundle/rootfs"; }) ];
  };
}
