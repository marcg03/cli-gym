cat > test_even.py <<'EOF'
import pytest
from num import is_even

@pytest.mark.parametrize("n, want", [(0, True), (7, False), (10, True), (-3, False)])
def test_is_even(n, want):
    assert is_even(n) == want
EOF
