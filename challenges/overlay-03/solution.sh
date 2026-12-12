printf 'final: prev: {\n  pass = prev.pass.override {\n    waylandSupport = true;\n    x11Support = false;\n  };\n}\n' > overlay.nix
