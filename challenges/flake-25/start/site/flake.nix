{
  outputs = { self }: {
    overlays.default = self: super: {
      tool = super.tool // { version = "${super.tool.version}-patched"; };
      banner = "tool ${self.tool.version}";
    };
  };
}
