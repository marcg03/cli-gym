{
  inputs = {
    lib.url = "path:./lib";
    tool.url = "path:./tool";
  };

  outputs = { self, lib, tool }: {
    # The lib version you use, and the one tool uses.
    libs = [ lib.version tool.libVersion ];
  };
}
