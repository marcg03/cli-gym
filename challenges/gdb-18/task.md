`core.dump` is a memory dump of `shop`. Its global array `orders` holds 300
`struct order`, each with the integer fields `id`, `qty`, `price` and `paid` (0
or 1). Save the sum of `qty * price` over the paid orders, one number, to
`out.txt`.
