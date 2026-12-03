In `wait.c`, `main` polls `ready` with `usleep`. Make it sleep on the condition
variable `cv` until the producer signals it instead.
