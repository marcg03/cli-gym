// free the list
void clear(List *l) {
    free(l->items);
}
