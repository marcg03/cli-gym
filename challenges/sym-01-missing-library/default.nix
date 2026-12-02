{
  title = "Run a program missing a library";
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
        cat > greet.c <<'C'
        int greet(int n) { int s = 0; for (int i = 0; i < n; i++) s += i * 7 % 13; return s; }
        C
        cat > report.c <<'C'
        #include <stdio.h>
        int greet(int);
        int main(void) { printf("report %d\n", greet(500)); return 0; }
        C
        mkdir -p $out/lib
        cc -shared -fPIC greet.c -o $out/lib/libgreet.so.1 -Wl,-soname,libgreet.so.1
        cc report.c -o $out/report -L$out/lib -l:libgreet.so.1
        patchelf --remove-rpath $out/report
        patchelf --set-rpath "$(dirname "$(cc -print-file-name=libc.so.6)")" $out/report
      '';
    in {
      environment.systemPackages = with pkgs; [ file binutils patchelf ];
      systemd.services.gym-files = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        serviceConfig.Type = "oneshot";
        script = "cp -r ${bin}/. /root/ && chmod -R u+w /root";
      };
    };
}
