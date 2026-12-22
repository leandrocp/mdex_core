# Changelog

### Features

- Add the `:makeup` engine to `syntax_highlight:`, and `priv/makeup.exs`, the HTML that a parser returns for it. A parser that does not highlight with makeup returns `MDEx.SyntaxHighlightError` for `engine: :makeup`.

## 0.1.0 (2026-12-21)

### Features

- Initial release: the `MDEx.Parser` behaviour, the `MDEx.*` node structs, the exceptions and the `MDEx.Options` contract that MDEx and its parsers share.
