cd site
git diff --name-only --diff-filter=AM deployed | rsync -a --files-from=- . ../upload/
