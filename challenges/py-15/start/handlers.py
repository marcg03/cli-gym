words = open('words.txt').read().split()
handlers = [lambda: print(w) for w in words]
for h in handlers:
    h()
