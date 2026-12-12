# Answer: Catch a file that only exists briefly

```sh
inotifywait -q -e create --format %f /srv/drop > out.txt
inotifywait -m /srv/drop                  # every event, as it happens
inotifywait -e create --format %f /srv/drop   # the first create, only the name
```

- inotify tells you about changes in a folder without polling: create, modify,
  delete, moved_to, close_write... `ls` in a loop would miss a file that lives
  for 200 ms.
- `-r` watches a tree, `-m` keeps watching. Scripts use it to react when a file
  arrives.

**Remember:** `inotifywait -m dir`.
