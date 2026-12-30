The container `app` is limited to 128 MiB of memory and is killed at every start. Its
script, `/root/app/start.sh`, takes half of the memory for a cache, but half of the
whole machine's. Change the script so that it takes half of the container's limit, whatever
that limit is, and get `app` running. Keep the limit.
