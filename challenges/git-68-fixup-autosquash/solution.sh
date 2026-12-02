h=$(git log --format=%h --grep='login timeout')
git commit -q --fixup=$h
GIT_SEQUENCE_EDITOR=: git rebase -q -i --autosquash $h~1
