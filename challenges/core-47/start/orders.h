struct customer {
    int id;
    char name[24];
    int tier;
    long credit;
};

struct product {
    int sku;
    int stock;
    long price;
    char title[40];
};

struct order {
    int id;
    struct customer *cust;
    struct product *item;
    int qty;
};
