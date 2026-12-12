{
  inputs.helpers.url = "path:./helpers";
  outputs = { self, helpers }: { answer = helpers.lib.double 21; };
}
