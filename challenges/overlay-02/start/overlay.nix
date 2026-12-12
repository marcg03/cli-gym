final: prev: {
  hello = final.hello.overrideAttrs { doCheck = false; };
}
