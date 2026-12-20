defmodule MDExCore.MixProject do
  use Mix.Project

  @source_url "https://github.com/leandrocp/mdex_core"
  @version "0.1.0-dev"

  def project do
    [
      app: :mdex_core,
      version: @version,
      elixir: "~> 1.16",
      deps: deps(),
      description: "The MDEx parser behaviour, node structs, exceptions and options contract",
      package: package(),
      docs: docs(),
      source_url: @source_url
    ]
  end

  def application, do: [extra_applications: []]

  defp package do
    [
      licenses: ["Apache-2.0"],
      links: %{GitHub: @source_url, MDEx: "https://hex.pm/packages/mdex"},
      files: ~w(lib priv mix.exs README.md LICENSE NOTICE)
    ]
  end

  defp deps do
    [
      {:nimble_options, "~> 1.0"},
      {:stream_data, "~> 1.0", only: :test},
      {:ex_doc, ">= 0.0.0", only: :dev, runtime: false}
    ]
  end

  defp docs do
    [
      main: "readme",
      source_ref: "main",
      extras: ["README.md"],
      groups_for_modules: [
        Contract: [MDEx.Parser, MDEx.Fragment, MDEx.Root, MDEx.Options],
        Exceptions: [
          MDEx.InvalidInputError,
          MDEx.DecodeError,
          MDEx.InvalidSelector,
          MDEx.ParseTimeExceededError,
          MDEx.ParseMemoryExceededError,
          MDEx.SyntaxHighlightError,
          MDEx.UnsupportedOptionError
        ],
        Nodes: ~r/^MDEx\./
      ]
    ]
  end
end
