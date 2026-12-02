{
  title = "Find the file a program misses";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }:
    let
      bin = pkgs.runCommandCC "bin" { } ''
        mkdir $out
        cat > app.c <<'C'
        #include <stdio.h>
        int main(void) {
          char path[64];
          snprintf(path, sizeof path, "/var/lib/%s/%x.db", "ledger", 0xbeef);
          FILE *f = fopen(path, "r");
          if (!f) { fprintf(stderr, "app: cannot start\n"); return 1; }
          puts("app: started");
          return 0;
        }
        C
        cc app.c -o $out/app
      '';
    in
    {
      environment.systemPackages = with pkgs; [ strace ];
      systemd.services.gym-files = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        serviceConfig.Type = "oneshot";
        script = "cp -r ${bin}/. /root/ && chmod -R u+w /root";
      };
    };
}
