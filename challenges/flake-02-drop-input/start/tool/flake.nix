{
  # Only needed for tool's own tests.
  inputs.testdata.url = "path:./testdata";

  outputs = { self, ... }: { version = "1.4"; };
}
