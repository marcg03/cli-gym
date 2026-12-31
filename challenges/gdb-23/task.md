In `inbox`, the global `inbox` points to a linked list of `struct msg` (`next` is
NULL in the last one) that grows and shrinks. The program doesn't store its length.
Write `len.py` so that after `source len.py`, `$len(LIST)` is the number of
messages in a list, in any gdb expression and in breakpoint conditions. Use it to
save to `out.txt` the `tick` of the first call of `poll_once(int tick)` made while
the list has 12 messages.
