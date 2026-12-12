{
  description = "A small shop";

  outputs = { self }: {
    lib.greet = name: "hello, ${name}";
    packages.x86_64-linux.default = derivation {
      name = "shop-1.4";
      system = "x86_64-linux";
      builder = "/bin/sh";
      args = [ "-c" "echo shop > $out" ];
    };
    settings = { port = 8080; workers = 4; };
  };
}
