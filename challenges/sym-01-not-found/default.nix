{
  title = "Run a program that is not found";
  difficulty = "medium";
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
        int main(void) { long s = 0; for (int i = 1; i <= 1000; i++) s += i * i % 97; printf("report %ld\n", s); return 0; }
        C
        cc report.c -o $out/report
        
        patchelf --set-interpreter /lib64/ld-linux-x86-64.so.2 $out/report
      '';
    in {
      environment.systemPackages = with pkgs; [ file binutils patchelf ];
      environment.stub-ld.enable = false;
      systemd.services.gym-files = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        serviceConfig.Type = "oneshot";
        script = "cp -r ${bin}/. /root/ && chmod -R u+w /root";
      };
    };
}
