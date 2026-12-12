jq -r '.[] | select(.email | test("@corp\\.example$"; "i")) | .name' users.json > out.txt
