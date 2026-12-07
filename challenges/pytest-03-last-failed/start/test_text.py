def test_upper():
    assert "a".upper() == "A"

def test_unicode_lower():
    assert "Ä".lower() == "ä"

def test_split():
    assert "a b".split() == ["a", "b"]

def test_broken():
    assert 1 + 1 == 3

def test_unicode_width_broken():
    assert len('x') == 2

def test_unicode_width():
    assert len("été") == 3

def test_strip():
    assert " x ".strip() == "x"
