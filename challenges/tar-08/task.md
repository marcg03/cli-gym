`tar -cf proj.tar proj --exclude=.git` warns that `--exclude` has no effect.
Create `proj.tar` from `proj` without any `.git` or `build` folder, and save
its listing (`tar -tf`) to `out.txt`.
