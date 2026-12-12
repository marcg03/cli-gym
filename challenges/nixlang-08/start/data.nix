{
  defaults = { port = 80; workers = 2; log = "info"; };
  overrides = { workers = 8; log = "debug"; };
}
