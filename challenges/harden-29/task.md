The service `app` keeps dying with "Bad system call". Keep its system call filter
as it is, but make a forbidden call fail with "Operation not permitted" instead
of killing it.
