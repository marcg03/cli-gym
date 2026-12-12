{
  name = "shop";
  ports = map (n: 8000 + n) [ 80 443 ];
  debug = 1 > 2;
}
