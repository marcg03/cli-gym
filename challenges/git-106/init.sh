git init -q -b main
git config user.name 'Sam Lee'
git config user.email sam@example.com
printf '.bash_history\nout.txt\n.gitconfig\n' >> .git/info/exclude
c() { echo "$2" >> notes.txt; git add notes.txt
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
c "$(date -d '40 days ago' -R)" 'Start the notes'
c "$(date -d '20 days ago' -R)" 'Add the meeting notes'
c "$(date -d '15 days ago' -R)" 'Fix a typo'
c "$(date -d '10 days ago' -R)" 'Add the release plan'
c "$(date -d '2 days ago' -R)" 'Update the release date'
