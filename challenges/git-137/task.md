The parser rewrite in `src` broke production. Make `src` exactly what it
was at tag `stable`, both in the working folder and staged for the next
commit, so that files added since then are gone too. Leave the rest of the
project and the history as they are.
