`copy` holds files with the same size and modification time as those in `data`,
but some contents differ, and a plain `rsync -a` skips them. Make `copy` match
`data`.
