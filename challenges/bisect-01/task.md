`gens/1` to `gens/64` hold 64 generations of an app's `config.ini`; each changes
one setting of the one before. Generation 1 passes `./test-gen 1`, generation 64
fails, and each test takes a few seconds. Find the first failing generation in
at most 8 tests. Save its number (line 1) and the line of `config.ini` that it
changed (line 2) to `out.txt`.
