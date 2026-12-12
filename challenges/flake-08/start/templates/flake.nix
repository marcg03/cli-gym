{
  outputs = { self }: {
    templates.python = { path = ./python; description = "A Python script"; };
    templates.shell = { path = ./shell; description = "A shell script"; };
  };
}
