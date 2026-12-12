`ledger.service` keeps crashing and restarting. Its core size limit is
unlimited, yet no core ever appears. Make its next crash leave a core in
`/var/crash`.
