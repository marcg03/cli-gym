let lib = import <nixpkgs/lib>; in
lib.makeExtensible (self: {
  host = "example.org";
  port = 8080;
  url = "http://${self.host}:${toString self.port}";
})
