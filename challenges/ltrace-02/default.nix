{
  title = "Find the variable a program reads";
  difficulty = "easy";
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
        int main(void) {
          char name[32];
          snprintf(name, sizeof name, "GYM_%s_%d", "REGION", 7 * 6);
          const char *v = getenv(name);
          printf("report for %s\n", v ? v : "nowhere");
          return 0;
        }
        C
        cc report.c -o $out/report
      '';
    in
    {
      environment.systemPackages = with pkgs; [ ltrace ];
      systemd.services.gym-files = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        serviceConfig.Type = "oneshot";
        script = "cp -r ${bin}/. /root/ && chmod -R u+w /root";
      };
    };
}
