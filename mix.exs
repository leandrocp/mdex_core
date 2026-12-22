defmodule MDExCore.MixProject do
  use Mix.Project

  @source_url "https://github.com/leandrocp/mdex_core"
  @version "0.2.0"

  def project do
    [
      app: :mdex_core,
      version: @version,
      elixir: "~> 1.16",
      deps: deps(),
      description: "MDEx core behaviors and options",
      package: package(),
      aliases: aliases(),
      source_url: @source_url
    ]
  end

  def application, do: [extra_applications: []]

  defp package do
    [
      licenses: ["Apache-2.0"],
      links: %{GitHub: @source_url, MDEx: "https://hex.pm/packages/mdex"},
      files: ~w(lib priv mix.exs docs.exs README.md CHANGELOG.md LICENSE NOTICE)
    ]
  end

  defp deps do
    [
      {:nimble_options, "~> 1.0"},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:stream_data, "~> 1.0", only: :test}
    ]
  end

  @spec aliases() :: [docs: ([String.t()] -> :ok)]
  defp aliases do
    [
      docs: &build_docs/1
    ]
  end

  @spec build_docs([String.t()]) :: :ok
  defp build_docs(_) do
    Mix.Task.run("compile")
    ex_doc = Path.join(Mix.path_for(:escripts), "ex_doc")

    if not File.exists?(ex_doc) do
      raise "cannot build docs because the ex_doc escript is not installed, " <>
              "make sure to run `mix escript.install hex ex_doc` before"
    end

    args = ["MDExCore", @version, Mix.Project.compile_path()]

    opts =
      ~w[--main readme --source-ref v#{@version} --source-url #{@source_url} --config docs.exs]

    case System.cmd(ex_doc, args ++ opts, into: IO.stream()) do
      {_, 0} -> :ok
      {_, status} -> Mix.raise("ex_doc failed with exit status #{status}")
    end
  end
end
