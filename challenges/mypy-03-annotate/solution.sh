cat > stats.py <<'EOF'
def mean(xs: list[float]) -> float:
    return sum(xs) / len(xs)


def counts(words: list[str]) -> dict[str, int]:
    c: dict[str, int] = {}
    for w in words:
        c[w] = c.get(w, 0) + 1
    return c


def first(xs: list[str]) -> str | None:
    return xs[0] if xs else None
EOF
