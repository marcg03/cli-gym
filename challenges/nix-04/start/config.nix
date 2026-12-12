builtins.listToAttrs (map (n: { name = "worker-${toString n}"; value = n; }) [ 1 2 3 4 5 6 7 ])
