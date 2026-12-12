import pytest

def test_upper():
    assert "a".upper() == "A"

def test_split():
    assert "a b".split() == ["a", "b"]

def test_strip():
    assert " x ".strip() == "x"

@pytest.mark.slow
def test_big():
    assert sum(range(10**5)) > 0

@pytest.mark.slow
def test_huge():
    assert sum(range(10**6)) > 0
