`./build.sh` compiles every file but fails to link, with
`multiple definition of 'score'`. Fix the sources, not `build.sh`, so that it
builds and `./game` prints `score 10`.
