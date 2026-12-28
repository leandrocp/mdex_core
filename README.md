# MDExCore

> [!WARNING]
> MDExCore is experimental. Its API may change in any release.

The contract between [MDEx](https://github.com/leandrocp/mdex) and the Markdown parsers used by MDEx.

## Installation

An application adds `mdex` and a parser package to its dependencies. MDEx uses the parser installed by the application, and `config/config.exs` selects one:

```elixir
config :mdex, parser: MDExNative # or MDExPure
```

A custom parser is set the same way, for example `config :mdex, parser: MyParser`.

A parser package adds `mdex_core` to its dependencies and implements `MDEx.Parser`:

```elixir
def deps do
  [
    {:mdex_core, "~> 0.3.0"}
  ]
end
```

mdex_core needs MDEx 0.16.0 or later.

## License

Apache License 2.0. See [LICENSE](https://github.com/leandrocp/mdex_core/blob/main/LICENSE).
