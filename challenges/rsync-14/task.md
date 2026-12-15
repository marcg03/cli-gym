`live/` is a mirror of `site/`, made with `--delete`. `cache` folders must
not be mirrored any more, but `rsync -a --delete --exclude=cache site/ live/`
leaves the old `live/cache` in place. Mirror `site` again so that
`live/cache` disappears too.
