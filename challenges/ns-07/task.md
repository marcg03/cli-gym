`sh run.sh` runs `ps` in a new PID namespace, yet `ps` still lists every process
of the machine. Fix `run.sh` so that `ps` shows only the processes of its
namespace.
