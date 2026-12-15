# For the core dump drills played without a debugger or binutils: init.sh (and
# check.sh) build the program and make its core through this helper, so gcc, gdb,
# binutils and elfutils are not on the player's PATH.
#   tools = p: [ p.xxd (import ../../lib/crash-tools.nix p) ];
#   gym-toolchain gcc -g -o prog prog.c
p: p.writeShellScriptBin "gym-toolchain" ''
  PATH=${p.lib.makeBinPath [ p.gcc p.gdb p.binutils p.elfutils ]}:$PATH exec "$@"
''
