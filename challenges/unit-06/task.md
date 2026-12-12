`setup` runs a script that finishes right away, and systemd shows it as
inactive. Make systemd treat it as a one-time job that stays active once it's
done, then start it.
