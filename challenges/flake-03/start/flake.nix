{
  outputs = { self }:
    let
      host = name: {
        config.networking.hostName = name;
        config.system.configurationRevision = builtins.hashString "sha256" name;
      };
    in
    {
      nixosConfigurations = {
        lenovo-loq = host "lenovo-loq";
        hetzner-cx23 = host "hetzner-cx23";
      };
    };
}
