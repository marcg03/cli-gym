rec {
  host = "db.internal";
  port = 5432;
  url = "postgres://${host}:${toString port}/shop";
}
