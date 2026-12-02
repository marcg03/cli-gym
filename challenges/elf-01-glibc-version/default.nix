{
  title = "Find the glibc a program needs";
  difficulty = "easy";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }:
    let
      bin = pkgs.runCommandCC "bin" { } ''
        mkdir $out
        cat > report.c <<'C'
        #include <stdio.h>
        #include <stdlib.h>
        int main(void) { printf("report %u\n", arc4random() % 100); return 0; }
        C
        cc report.c -o $out/report
      '';
    in {
      environment.systemPackages = with pkgs; [ binutils ];
      systemd.services.gym-files = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        serviceConfig.Type = "oneshot";
        script = "cp -r ${bin}/. /root/ && chmod -R u+w /root";
      };
    };
}
