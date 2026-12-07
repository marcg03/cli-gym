`ledger.service` crashed and `coredumpctl` lists it, but there is no core to
debug, though `coredump.conf` keeps cores. Make its next crash keep a core,
then run `systemctl start ledger` to crash it again.
