`su - alice` gives her a shell where every command fails with
`fork: retry: Resource temporarily unavailable`, though she runs nothing else
in it. Make her shell work again, without raising her process limit.
