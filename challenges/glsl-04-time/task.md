`time` is the number of seconds since the window opened. Make the whole window
pulse red: red is `abs(sin(time))`, green and blue are 0.0.

See a frame with `render shader.frag`, or a given moment with
`RENDER_TIME=1.5 render shader.frag`.
