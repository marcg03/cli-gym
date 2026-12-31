`gdb -q -batch -x change.py ./bank` should end with the balance before and after
the call of `deposit`: `before 100 after 350`. It prints `before 350 after 350`.
Fix `change.py`.
