In `till`, gdb shows a `struct money` as `{cents = 1250, currency = "EUR"}`. Write
`money.py` so that after `source money.py`, gdb's `print` shows every `struct
money` as `12.50 EUR`, also one inside another struct. Always two decimals: 5
cents are `0.05`. `cents` is never negative.
