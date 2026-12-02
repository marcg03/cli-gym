In `shader.frag`, `uv` goes from 0 to 1 across the window. Paint black where `uv.x` is below 0.5 and white elsewhere, without `if` or `?:`.

See it with `play shader.frag`.
