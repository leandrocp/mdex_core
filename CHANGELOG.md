# Changelog

## 0.2.0 (2026-12-22)

### Features

- Add the `:makeup` engine to `syntax_highlight:`, and `priv/makeup.exs`, the HTML that a parser returns for it. A parser that does not highlight with makeup returns `MDEx.SyntaxHighlightError` for `engine: :makeup`.

### Documentation

- The `c:MDEx.Parser.safe_html/2` callback uses `MDEx.Options.default_sanitize_options/0` when `sanitize:` is missing and turns the sanitizer off for `sanitize: nil`.

## 0.1.0 (2026-12-21)

### Features

- Initial release: the `MDEx.Parser` behaviour, the `MDEx.*` node structs, the exceptions and the `MDEx.Options` contract that MDEx and its parsers share.
