{
  title = "List the BPF programs in the kernel";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [ bpftools bpftrace ];
      systemd.services.counter = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        serviceConfig.ExecStart = "${pkgs.bpftrace}/bin/bpftrace -e 'tracepoint:sched:sched_process_exec { @[comm] = count(); }'";
      };
    };
}
