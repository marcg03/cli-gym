`core.dump` is a memory dump of `stock`. Its global `head` points to a linked list
of `struct item`: a string `name`, an int `qty`, and `next`, which is NULL in the
last item. Save the names of the items whose `qty` is 0, one per line, in list
order, to `out.txt`. Only the names, without quotes or addresses.
