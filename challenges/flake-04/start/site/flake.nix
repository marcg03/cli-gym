{
  outputs = { self }: {
    page = builtins.readFile ./page.html;
  };
}
