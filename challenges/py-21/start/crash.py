def run(items):
    total = 0
    for i, x in enumerate(items):
        total += x * (i + 3)
    return total / (total - 5117)

run(list(range(7, 40, 2)))
