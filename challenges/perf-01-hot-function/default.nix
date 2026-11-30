{
  title = "Find where a program spends its CPU";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }:
    let
      bin = pkgs.runCommandCC "bin" { } ''
        mkdir $out
        cat > burner.c <<'C'
        #include <stdio.h>
        static volatile unsigned long sink;
        __attribute__((noinline)) static void tidy_up(void) { for (int i = 0; i < 1000; i++) sink += i; }
        __attribute__((noinline)) static void crunch_numbers(void) { for (long i = 0; i < 200000000; i++) sink += i * i; }
        int main(void) { for (;;) { crunch_numbers(); tidy_up(); } }
        C
        cc -O1 -fno-omit-frame-pointer burner.c -o $out/burner
      '';
    in
    {
      environment.systemPackages = with pkgs; [ perf ];
      systemd.services.burner = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        serviceConfig.ExecStart = "${bin}/burner";
      };
    };
}
