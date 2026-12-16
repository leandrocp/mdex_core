# MDExCore

The contract between [MDEx](https://github.com/leandrocp/mdex) and the Markdown parsers it runs on.

MDExCore holds:

- `MDEx.Parser`, the behaviour a parser implements
- the node structs, such as `MDEx.Heading` and `MDEx.Text`, with `Access` and `Enumerable` on each node
- the exceptions a parser returns, such as `MDEx.InvalidInputError` and `MDEx.DecodeError`
- `priv/options.exs`, the `extension`, `parse` and `render` options every parser accepts

Applications use MDEx and don't add MDExCore themselves. A parser depends on MDExCore only, and an
application selects it in `config/config.exs`:

```elixir
config :mdex, parser: MyParser
```

## Installation

Add `mdex_core` to the dependencies of the parser in `mix.exs`:

```elixir
def deps do
  [
    {:mdex_core, github: "leandrocp/mdex_core"}
  ]
end
```

## License

Apache License 2.0. See [LICENSE](LICENSE).
