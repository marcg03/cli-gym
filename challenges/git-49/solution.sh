git bisect start HEAD $(git rev-list --max-parents=0 HEAD) >/dev/null
git bisect run sh test.sh >/dev/null 2>&1
git log -1 --format=%s refs/bisect/bad > out.txt
git bisect reset >/dev/null 2>&1
