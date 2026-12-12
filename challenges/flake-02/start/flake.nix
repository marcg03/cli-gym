{
  inputs = {
    tool.url = "path:./tool";
  };

  outputs = { self, tool }: {
    version = tool.version;
  };
}
