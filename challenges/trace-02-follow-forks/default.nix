{
  title = "Trace a program's child processes";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }:
    let
      bin = pkgs.runCommandCC "bin" { } ''
        mkdir $out
        cat > launch.c <<'C'
        #include <stdio.h>
        #include <unistd.h>
        #include <sys/wait.h>
        int main(void) {
          pid_t p = fork();
          if (p == 0) {
            char path[64];
            snprintf(path, sizeof path, "/etc/%s/%s-%d.conf", "gym", "worker", 42 * 17);
            FILE *f = fopen(path, "r");
            _exit(f ? 0 : 3);
          }
          int st; waitpid(p, &st, 0);
          puts("launcher: done");
          return 0;
        }
        C
        cc launch.c -o $out/launcher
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
