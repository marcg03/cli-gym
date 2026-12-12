. ./env.sh; nix eval --raw --impure --expr 'builtins.getEnv "GREETING"' > out.txt 2>/dev/null
