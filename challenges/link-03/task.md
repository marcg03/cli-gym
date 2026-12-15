`build.sh` builds `orbit` as a static program but fails with
`undefined reference to 'sqrt'`, although `static-libs/libm.a` has it. Fix
`build.sh` so that it builds a working, static `orbit`.
