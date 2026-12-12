Inside `proj/api/` you get `API_PORT` but lose `proj/`'s `DATABASE_URL`.
Make `proj/api/.envrc` load the parent's `.envrc` too, without copying its
lines. Allow what you change.
