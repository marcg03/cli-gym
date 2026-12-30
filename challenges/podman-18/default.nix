{
  title = "Find which container a busy process belongs to";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  machine = import ../../lib/podman.nix {
    extra = ''
      for c in api jobs mailer search; do
        busy=
        if [ $c = mailer ]; then busy=1; fi
        podman run -d --name $c -e BUSY=$busy gym-app:1 sh -c 'while [ "$BUSY" ]; do :; done; sleep infinity'
      done
    '';
  };
}
