from slug import slug

def test_spaces():
    assert slug("Hello  World") == "hello-world"

def test_one():
    assert slug("Nix") == "nix"
