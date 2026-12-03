good=1 bad=64
while [ $((bad - good)) -gt 1 ]; do
  mid=$(( (good + bad) / 2 ))
  if ./test-gen $mid >/dev/null; then good=$mid; else bad=$mid; fi
done
{ echo $bad; diff gens/$good/config.ini gens/$bad/config.ini | sed -n 's/^> //p'; } > out.txt
