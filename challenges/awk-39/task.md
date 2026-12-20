`awk '{ gsub(/[:digit:]/, "") } 1' scores.txt` is meant to remove the digits,
but it removes letters instead. Save `scores.txt` without its digits to
`out.txt`.
