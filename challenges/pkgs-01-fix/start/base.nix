# A set that refers to itself: self is the finished set.
self: {
  host = "example.org";
  port = 8080;
  url = "http://${self.host}:${toString self.port}";
}
