# Answer: No matching creation rules

"error loading config: no matching creation rules found": the rule's
`path_regex` is `^secrets/.*\.yml$`, and the file ends in `.yaml`.

```yaml
  - path_regex: ^secrets/.*\.ya?ml$
```

```sh
sops -e -i secrets/wireguard.yaml
```

- The regex is matched against the path relative to `.sops.yaml`. Rules are
  tried in order and the first match wins, so put narrow rules (one host's
  files) above broad ones.

**Remember:** "no matching creation rules" = check `path_regex` against the path.
