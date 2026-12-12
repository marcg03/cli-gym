# Answer: Understand day of month plus day of week

5: when both day of month and day of week are restricted, cron runs when
*either* matches. December 2026 has 4 Fridays (4, 11, 18, 25) plus the 13th
(a Sunday), so 5 runs, not 0.

- For "Friday the 13th", keep one field and test the other in the command:
  `0 9 13 * * [ "$(date +\%u)" = 5 ] && report`.

**Remember:** dom and dow both set = OR, not AND.
