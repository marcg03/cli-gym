`snap1` is yesterday's copy of `site`. Make today's snapshot `snap2`: a full
copy of `site`, where files unchanged since `snap1` are hard links to
`snap1`'s files instead of new copies.
