`lib/libaudit.so` logs each program that loads it. Make `report` always load it,
without `LD_PRELOAD`, without rebuilding `report`, and without touching any
file but `report`.
