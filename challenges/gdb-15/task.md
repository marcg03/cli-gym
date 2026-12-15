The running program `archivist` has a function `dump_state()` that writes its
counters to `/root/state.txt`, but nothing ever calls it. Make the running
process call it, without stopping it for good.
