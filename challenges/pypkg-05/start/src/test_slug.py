import urllib.request
from slug import slug

def test_spaces():
    assert slug("Hello  World") == "hello-world"

def test_one():
    assert slug("Nix") == "nix"

def test_download():
    urllib.request.urlopen("https://example.org", timeout=5)
