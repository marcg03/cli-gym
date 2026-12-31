struct money { long cents; char currency[4]; };
struct sale { int id; struct money price; };

struct money coffee = {1250, "EUR"};
struct money gum = {5, "USD"};
struct sale last = {71, {200000, "CHF"}};

int main(void) { return 0; }
