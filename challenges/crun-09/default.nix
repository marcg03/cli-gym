{
  title = "Add a bind mount to an OCI container";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.crun p.jq ];
  machine = import ../../lib/rootfs.nix {
    path = "/srv/ct.tmp";
    extra = ''
      mkdir -p /root/bundle && mv /srv/ct.tmp /root/bundle/rootfs
      (cd /root/bundle && crun spec && jq '.process.terminal = false | .process.args = [ "sleep", "1000" ] | .hostname = "gym-ct" | .root.readonly = true' config.json > c && mv c config.json)
      mkdir -p /srv/data && echo hi > /srv/data/note
    '';
    tools = p: [ p.crun p.jq ];
    config = { pkgs, ... }: { };
  };
}
