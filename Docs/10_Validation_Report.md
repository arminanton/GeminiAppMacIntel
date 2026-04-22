# Validation report

## Syntax parse

Command:

```bash
python3 Scripts/parse_swift_sources.py --blueprint-root .
```

Result:

```text
Parsed 121 Swift files successfully.
```

## Notes

- This validates Swift source syntax only.
- It does not replace a real Xcode build on macOS.
- It is still useful for catching broken merges and malformed generated source files before packaging a new drop.
