{
  inputs.helpers.url = "path:/tmp/helpers";
  outputs = { self, helpers }: { answer = helpers.lib.double 21; };
}
