nix eval --impure --raw --expr 'builtins.getEnv "GREETING"' > out.txt
