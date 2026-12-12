let port = 8000; in
[
  { name = "web"; port = port + 80; }
  { name = "db"; port = port + 432; }
]
