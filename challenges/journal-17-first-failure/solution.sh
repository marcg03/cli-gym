for b in $(journalctl --list-boots --no-legend | awk '{ print $1 }'); do
  if journalctl -b "$b" -u backup -p err -q | grep -q .; then echo "$b"; break; fi
done > out.txt
