# git

## approxidate (medium)
Which dates do `git log --since` and `--until` take?
---
Git's loose "approxidate" grammar: `'2 weeks ago'`, `2.weeks.ago`,
`yesterday`, `'last friday'`, `noon`, `2026-01-31`. Unknown words are
ignored rather than rejected, so check the result.
