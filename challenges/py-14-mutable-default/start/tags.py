def add_tag(tag, tags=[]):
    tags.append(tag)
    return tags

for t in open('input.txt').read().split():
    print(add_tag(t))
