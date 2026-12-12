{
  title = "Change what an OCI container runs";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.crun p.jq ];
  machine = import ../../lib/rootfs.nix {
    path = "/srv/ct.tmp";
    extra = ''
      mkdir -p /root/bundle && mv /srv/ct.tmp /root/bundle/rootfs
      (cd /root/bundle && crun spec && jq '.process.terminal = false | .process.args = [ "sh" ] | .hostname = "gym-ct7" | .root.readonly = true' config.json > c && mv c config.json)
    '';
    tools = p: [ p.crun p.jq ];
    config = { pkgs, ... }: { };
  };
}
