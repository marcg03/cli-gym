# Answer: Upload a file through a web form

```sh
curl -F file=@invoice.pdf http://127.0.0.1:8080/upload
```

- `-F` fields: `name=value` text, `name=@file` file upload, `name=<file`
  the file's content as a text field, `;type=application/pdf` sets its type.
- `-d @file` sends the file as a plain POST body instead, and `-T file` PUTs
  it: neither is what an upload form does.

**Remember:** `curl -F name=@file` sends a multipart/form-data POST with the file in it.
