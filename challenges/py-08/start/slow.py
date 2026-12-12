def parse(n):
    return [str(i) for i in range(n)]

def crunch(n):
    t = 0
    for i in range(n):
        t += i * i % 7
    return t

def main():
    parse(1000)
    crunch(3_000_000)
    parse(1000)

main()
