`/etc/hosts` maps `db.internal` to `10.4.0.7`, yet `getent hosts db.internal`
finds nothing. Fix it.
