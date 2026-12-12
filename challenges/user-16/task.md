`alice` was added to the group `devs` (see `id alice`), yet her service `sync`
still can't write to `/srv/shared`, a folder for `devs`. Make it write there,
without changing the folder or the service.
