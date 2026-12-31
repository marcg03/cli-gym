In `queue`, `struct job` has an int `prio` and a pointer `next`, NULL in the last
job. Write `jobs.py` so that after `source jobs.py`, gdb has a new command `jobs`:
`jobs EXPR` takes any expression that is a `struct job *`, such as `waiting` or
`waiting->next`, and prints the `prio` of each job from there on, one per line. It
prints nothing for a NULL pointer.
