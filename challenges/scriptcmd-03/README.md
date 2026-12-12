# Answer: Record with timing

```sh
script -q -T count.tm -c ./countdown count.log
scriptreplay -T count.tm count.log      # to watch it again
```

- `-T FILE` (`--log-timing`) writes, for each chunk of output, the delay before
  it and its size. `scriptreplay` uses both files to play it back.
- Older versions spelled it `-t`, with the timing going to stderr.

**Remember:** `script -T timing.tm log`.
