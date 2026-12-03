# Answer: Bisect to the first bad generation

```sh
good=1 bad=64
while [ $((bad - good)) -gt 1 ]; do
  mid=$(( (good + bad) / 2 ))
  if ./test-gen $mid; then good=$mid; else bad=$mid; fi
done
echo "first bad: $bad"
diff gens/$good/config.ini gens/$bad/config.ini     # > max_body=4m
```

- Bisection keeps a known good and a known bad point and tests the middle,
  halving the range each time: 64 candidates take log2(64) = 6 tests, not up
  to 63. It only works if, once bad, every later one is bad too.
- The same idea everywhere: `git bisect run ./test.sh` over commits,
  NixOS generations (`nixos-rebuild switch --rollback`, or boot an older one),
  `nix bisect`-style scripts over nixpkgs revisions, the boots in a journal.
- Then read the diff between the last good and the first bad: the culprit is in
  there.

**Remember:** good, bad, test the middle; then diff the two neighbours.
