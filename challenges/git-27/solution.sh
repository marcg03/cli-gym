git revert --no-edit $(git log --format=%h --grep='at staging') >/dev/null
