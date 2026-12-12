`coredumpctl` lists the crash of `ledger`, but there is no core to debug. Make
the next crash keep its core, then run `systemctl start ledger` to crash it
again.
