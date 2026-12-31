`app` comes with `app-gdb.py`, which makes gdb show `room` as `21.5 C`. But `gdb
./app` prints a warning and `print room` still shows `{tenths = 215}`. Make plain
`gdb ./app` load the script every time, without trusting the scripts of every
folder on the machine.
