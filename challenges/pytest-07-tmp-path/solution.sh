cat > test_save.py <<'EOF'
from notes import save

def test_save(tmp_path):
    f = tmp_path / "a.txt"
    save(f, "hi")
    assert f.read_text() == "hi"
EOF
