{
  inputs.config.url = "path:./config-prod";
  outputs = { self, config }: {
    url = config.url;
  };
}
