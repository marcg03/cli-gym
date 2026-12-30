The service `cache` loads 120 MiB into memory when it starts, then creates
`/run/cache.ready`. That should take a second, but it takes many minutes, with
the CPU idle and nothing killed. Find the cause and fix it.
