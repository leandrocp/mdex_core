# Changelog

## [0.3.1](https://github.com/leandrocp/mdex_core/compare/v0.3.0...v0.3.1) (2026-12-31)

### Bug Fixes

- Expect a fence theme to win over html_multi_themes in [\#13](https://github.com/leandrocp/mdex_core/pull/13)
- Expect a highlighted line color for each Lumis theme in [\#14](https://github.com/leandrocp/mdex_core/pull/14)
- Expect the light color before each light-dark() color in [\#15](https://github.com/leandrocp/mdex_core/pull/15)

## [0.3.0](https://github.com/leandrocp/mdex_core/compare/v0.2.2...v0.3.0) (2026-12-28)

### Features

- Add parse.ignore_empty_links in [\#7](https://github.com/leandrocp/mdex_core/pull/7)
- Add extension.math_latex_block in [\#8](https://github.com/leandrocp/mdex_core/pull/8)
- Add latex to MDEx.Math and MDEx.MathBlock in [\#9](https://github.com/leandrocp/mdex_core/pull/9)
- **Breaking:** Parsers must require mdex_core 0.3.0 in [\#12](https://github.com/leandrocp/mdex_core/pull/12)

## [0.2.2](https://github.com/leandrocp/mdex_core/compare/v0.2.1...v0.2.2) (2026-12-23)

### Other Changes

- Add `priv/lumis.exs`, the HTML that a parser returns for `syntax_highlight: [engine: :lumis]`

## [0.2.1](https://github.com/leandrocp/mdex_core/compare/v0.2.0...v0.2.1) (2026-12-22)

### Bug Fixes

- Link the safe_html/2 callback and silence a test type warning

### Documentation

- Name the error for a missing syntax_highlight engine

## 0.2.0 (2026-12-22)

### Features

- Add the `:makeup` engine to `syntax_highlight:`, and `priv/makeup.exs`, the HTML that a parser returns for it. A parser that does not highlight with makeup returns `MDEx.SyntaxHighlightError` for `engine: :makeup`.

### Documentation

- The `c:MDEx.Parser.safe_html/2` callback uses `MDEx.Options.default_sanitize_options/0` when `sanitize:` is missing and turns the sanitizer off for `sanitize: nil`.

## 0.1.0 (2026-12-21)

### Features

- Initial release: the `MDEx.Parser` behaviour, the `MDEx.*` node structs, the exceptions and the `MDEx.Options` contract that MDEx and its parsers share.
