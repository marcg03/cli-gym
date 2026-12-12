def mean(xs):
    return sum(xs) / len(xs)


def counts(words):
    c = {}
    for w in words:
        c[w] = c.get(w, 0) + 1
    return c


def first(xs):
    return xs[0] if xs else None
