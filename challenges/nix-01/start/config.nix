let base = 8000; in {
  name = "shop";
  port = base + 80;
  replicas = builtins.length [ "a" "b" "c" ];
}
