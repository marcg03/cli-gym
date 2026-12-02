git rebase -q --onto $(git log --format=%h --grep='at staging')~1 $(git log --format=%h --grep='at staging')
