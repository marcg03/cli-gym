find photos -name '*.jpeg' -exec sh -c 'for f; do mv "$f" "${f%.jpeg}.jpg"; done' sh {} +
