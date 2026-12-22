# mdex_core Agent Guidelines

mdex_core is the contract shared by MDEx, mdex_native and mdex_pure: the `MDEx.Parser` behaviour, the `MDEx.*` node structs with their `Access` and `Enumerable` implementations, the exceptions and `priv/options.exs`. A change here is a change in all four packages.

- No useless or stupid comments. Ideally we should have NO comments, as they are usually used to justify workarounds or are useless.
- Every function, public and private, has a detailed `@spec`. Use precise types and `@type`/`@typep` definitions, not `term()` or `any()`: the types help the compiler, especially on the latest Elixir.
- A deprecated function says so only through `@deprecated "Use X instead."` on the function, so every caller gets a compile warning. Never write a deprecation note for a function in a `@moduledoc`, a `@doc`, a `@typedoc` or the README. Only a whole deprecated module keeps `@moduledoc deprecated:`, because Elixir has no `@deprecated` for modules.
- Support Elixir `~> 1.16`. `mix compile --warnings-as-errors` and `mix format --check-formatted` pass on Elixir 1.16 and on the latest Elixir.
- The only runtime dependency is `nimble_options`. Never add MDEx, mdex_native, mdex_pure or any other parser as a dependency, and name no parser in code or docs.
- mdex_core holds data and the contract, not parsing or rendering. Code that only MDEx or only one parser needs stays in that package.
- Keep every module under its `MDEx.` name, so code that matches `%MDEx.Heading{}` or rescues `MDEx.DecodeError` does not change.
- A node struct change must stay in step with the parsers: mdex_native encodes and decodes each node in `native/mdex_native_nif/src/types/document.rs` with `#[module = "MDEx.X"]`, and mdex_pure builds each node in its parser and renderers. Update `MDEx.Parser.md_node/0` when a node is added or removed.
- `priv/options.exs` is the options contract: the type, default and description of each `extension`, `parse`, `render` and `budget` option. MDEx builds its schemas from it, and each parser builds its `Options` module from it with `Application.app_dir(:mdex_core, "priv/options.exs")`. A new option also needs its field in mdex_native's `native/mdex_native_nif/src/types/options.rs`.
- A new callback, a new option, a changed node field or a changed exception field is a breaking change for every parser and needs a new minor version. Before releasing it, run the MDEx suite on mdex_native and on mdex_pure with this checkout through `MDEX_CORE_PATH`.
- An exception returned by a parser is one of the types in `MDEx.Parser.markdown_error/0` and `MDEx.Parser.document_error/0`. Keep each `message/1` stable, because applications match on it in logs and tests.
- Never add ex_doc as a dependency. `mix docs` is an alias that runs the ex_doc escript, installed with `mix escript.install hex ex_doc`, with the options in `docs.exs`. It writes the docs to `doc/`.
- Each test checks one behaviour, and its name says that behaviour. Never put several scenarios in one test.
- A release pull request, such as the one `leandrocp/github-actions/elixir-release` opens, ends its description with `Diff: [vPREV...SHA](https://github.com/OWNER/REPO/compare/vPREV...SHA)`, a compare link from the previous release tag to the head commit of the release pull request. No release action runs in this repository; write the line by hand, and update it at each push.
