# sleep

## units
Which units does GNU sleep take?
---
`s` (default), `m`, `h`, `d`, with fractions: `sleep 1.5h`, `sleep 0.2`.
`sleep infinity` never ends.

## sum (medium, react)
`sleep 1h30m` fails with "invalid time interval". Fix?
---
Each argument is one number and one unit; sleep sums the arguments:
`sleep 1h 30m`.

## timeout
Which duration grammar does `timeout` use?
---
sleep's, for one number: `timeout 90 cmd`, `timeout 1.5m cmd`; `-k 5s` the
extra time before SIGKILL.
