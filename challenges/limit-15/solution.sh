systemd-run --scope -p MemoryMax=200M -p OOMPolicy=continue bash -c './build.sh; ./test.sh'
