{
  title = "Recognize a binary for another CPU";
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
        cat > report.c <<'C'
        #include <stdio.h>
        int main(void) { long s = 0; for (int i = 1; i <= 1000; i++) s += i * i % 97; printf("report %ld\n", s); return 0; }
        C
        cc report.c -o $out/report
        
        cp $out/report $out/tool
        rm $out/report
        # e_machine (offset 18) = 0xb7: AArch64
        printf '\xb7' | dd of=$out/tool bs=1 seek=18 conv=notrunc status=none
      '';
    in {
      environment.systemPackages = with pkgs; [ file binutils ];
      systemd.services.gym-files = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        serviceConfig.Type = "oneshot";
        script = "cp -r ${bin}/. /root/ && chmod -R u+w /root";
      };
    };
}
