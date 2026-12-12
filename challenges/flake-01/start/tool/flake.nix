{
  inputs.lib.url = "path:./lib-old";
  outputs = { self, lib }: { libVersion = lib.version; };
}
