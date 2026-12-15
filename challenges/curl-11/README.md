# Answer: Delete a record through an API

```sh
curl -X DELETE -H 'X-Api-Key: k3y' http://127.0.0.1:8080/api/items/3
```

- `-X` only changes the method word. For POST use `-d` (which also sends a
  body); `-X POST` with no data sends an empty POST.
- Don't combine `-X GET` or `-X POST` with `-L`: the method sticks across
  redirects where curl would otherwise switch it.
- `-I` (HEAD) is not `-X HEAD`: with `-X HEAD` curl waits for a body.

**Remember:** `curl -X METHOD` sets the request method: DELETE, PUT, PATCH.
