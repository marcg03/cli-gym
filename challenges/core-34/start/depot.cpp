#include <cstdio>
#include <vector>

namespace inventory {
struct Item { int sku; int qty; };

class Shelf {
  public:
    explicit Shelf(int n) : slots(n, nullptr) {}
    void put(int i, Item *it) { slots[i] = it; }
    int count(int i) const { return slots[i] ? slots[i]->qty : 0; }
    int take(int i, int n) { slots[i]->qty -= n; return slots[i]->qty; }
  private:
    std::vector<Item *> slots;
};
}

int main() {
    inventory::Shelf s(4);
    inventory::Item a{101, 9}, b{102, 4};
    s.put(0, &a);
    s.put(1, &b);
    for (int i = 0; i < 3; i++)
        std::printf("%d %d\n", s.count(i), s.take(i, 2));
}
