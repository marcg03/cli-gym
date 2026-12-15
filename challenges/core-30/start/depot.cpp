#include <cstdio>
#include <vector>

namespace inventory {
struct Item { int sku; int qty; };

class Shelf {
  public:
    explicit Shelf(int n) : slots(n, nullptr) {}
    void put(int i, Item *it) { slots[i] = it; }
    int take(int i, int n) { slots[i]->qty -= n; return slots[i]->qty; }
  private:
    std::vector<Item *> slots;
};

class Depot {
  public:
    Depot() : shelf(4) {}
    Shelf shelf;
};
}

int main() {
    inventory::Depot d;
    inventory::Item a{101, 9}, b{102, 4};
    d.shelf.put(0, &a);
    d.shelf.put(1, &b);
    for (int i = 0; i < 3; i++)
        std::printf("%d\n", d.shelf.take(i, 2));
}
