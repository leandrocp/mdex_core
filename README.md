# MDExCore

> [!WARNING]
> MDExCore is experimental. Its API may change in any release.

The contract between [MDEx](https://github.com/leandrocp/mdex) and the Markdown parsers used by MDEx.

MDExCore holds:

- `MDEx.Parser`, the behaviour implemented by a parser, `MDEx.Fragment`, the node or list of nodes a parser renders as a document, and `MDEx.Root`, the root map of a document
- the node structs, such as `MDEx.Heading` and `MDEx.Text`, with `Access` and `Enumerable` on each node
- the exceptions returned by a parser, such as `MDEx.InvalidInputError` and `MDEx.DecodeError`
- `priv/options.exs`, the `extension`, `parse` and `render` options accepted by every parser
- `MDEx.Options`, the options struct built from `priv/options.exs`, which MDEx and every parser accept

## Installation

An application adds `mdex` and a parser package to its dependencies. MDEx uses the first-party parser installed by the application, and `config/config.exs` selects a third-party parser:

```elixir
config :mdex, parser: MyParser
```

A parser package adds `mdex_core` to its dependencies and implements `MDEx.Parser`:

```elixir
def deps do
  [
    {:mdex_core, "~> 0.1.0"}
  ]
end
```

mdex_core needs MDEx 0.16.0 or later in the same application. MDEx 0.15 defines the same modules, so `mix release` stops with `Duplicated modules`.

## License

Apache License 2.0. See [LICENSE](https://github.com/leandrocp/mdex_core/blob/main/LICENSE).
