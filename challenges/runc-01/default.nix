{
  title = "Run the same OCI bundle with runc";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.runc p.jq ];
  machine = import ../../lib/rootfs.nix {
    path = "/srv/ct.tmp";
    extra = ''
      mkdir -p /root/bundle && mv /srv/ct.tmp /root/bundle/rootfs
      (cd /root/bundle && crun spec && jq '.process.terminal = false | .process.args = [ "sleep", "1000" ] | .hostname = "gym-ct" | .root.readonly = true' config.json > c && mv c config.json)
    '';
    tools = p: [ p.crun p.jq ];
    config = { pkgs, ... }: { };
  };
}
