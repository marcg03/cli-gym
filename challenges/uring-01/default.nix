{
  title = "Fix a program denied io_uring";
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
        cat > reader.c <<'C'
        #include <stdio.h>
        #include <string.h>
        #include <errno.h>
        #include <unistd.h>
        #include <sys/syscall.h>
        #include <linux/io_uring.h>
        int main(void) {
          struct io_uring_params p;
          memset(&p, 0, sizeof p);
          int fd = syscall(__NR_io_uring_setup, 8, &p);
          if (fd < 0) { fprintf(stderr, "reader: cannot set up fast I/O: %s\n", strerror(errno)); return 1; }
          puts("reader: ready");
          return 0;
        }
        C
        cc reader.c -o $out/reader
      '';
    in
    {
      environment.systemPackages = with pkgs; [ strace ];
      systemd.services.gym-files = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        path = [ pkgs.procps pkgs.coreutils ];
        serviceConfig.Type = "oneshot";
        script = "sysctl -w kernel.io_uring_disabled=2; cp ${bin}/reader /root/";
      };
    };
}
