defmodule MDEx.OptionsTest do
  use ExUnit.Case, async: false
  use ExUnitProperties

  alias MDEx.Options

  @contract Options.contract()
  @groups [:extension, :parse, :render, :budget]

  test "every entry of cases in priv/options.exs" do
    for {options, expected} <- @contract.cases do
      result =
        case Options.validate(options) do
          {:ok, %Options{}} -> :ok
          {:error, %NimbleOptions.ValidationError{keys_path: keys_path, key: key}} -> {:error, keys_path, key}
        end

      assert {options, result} == {options, expected}
    end
  end

  test "valid options and a struct never call NimbleOptions.validate/2" do
    options = [extension: [table: true, header_id_prefix: "h-"], render: %{list_style: :plus, width: 80}, budget: nil, sanitize: false]
    struct = Options.validate!(options)
    every_option = Map.new(@groups, &{&1, Map.fetch!(struct, &1)})

    calls =
      traced_calls(fn ->
        for given <- [[], %{}, options, every_option, struct] do
          assert {:ok, _validated} = Options.validate(given)
        end
      end)

    assert calls == []
  end

  test "invalid options call NimbleOptions.validate/2 once" do
    calls = traced_calls(fn -> assert {:error, _error} = Options.validate(extension: [table: 1]) end)

    assert calls == [{NimbleOptions, :validate, 2}]
  end

  test "schema/1 holds each group's defaults" do
    for group <- @groups do
      assert Map.new(NimbleOptions.validate!([], Options.schema(group))) == Map.fetch!(Options.validate!([]), group)
    end
  end

  test "schema/1 of each group refuses an unknown option" do
    for group <- @groups do
      assert {:error, %NimbleOptions.ValidationError{key: [:nope]}} = NimbleOptions.validate([nope: true], Options.schema(group))
    end
  end

  test "schema(:sanitize) holds the sanitize defaults" do
    assert Map.new(NimbleOptions.validate!([], Options.schema(:sanitize))) == Options.validate!(sanitize: []).sanitize
  end

  test "validate!/1 raises the error validate/1 returns" do
    assert {:error, error} = Options.validate(extension: [tabel: true])
    assert_raise NimbleOptions.ValidationError, Exception.message(error), fn -> Options.validate!(extension: [tabel: true]) end
  end

  @struct_message "expected a keyword list, a map with atom keys or a %MDEx.Options{} struct, got a %URI{} struct"

  test "validate/1 refuses a struct of another module by its module name" do
    assert {:error, %NimbleOptions.ValidationError{keys_path: [], value: URI, message: @struct_message}} =
             Options.validate(%URI{host: "secret.example"})
  end

  test "validate!/1 raises for a struct of another module with its module name" do
    assert_raise NimbleOptions.ValidationError, @struct_message, fn -> Options.validate!(struct(URI, [])) end
  end

  test "a struct as a group is refused by its module name" do
    for group <- @groups do
      message = "expected a keyword list, a map with atom keys or nil for #{inspect(group)}, got a %URI{} struct"

      assert {^group, {:error, %NimbleOptions.ValidationError{keys_path: [], key: ^group, value: URI, message: ^message}}} =
               {group, Options.validate([{group, %URI{host: "secret.example"}}])}
    end
  end

  test "an empty or full sanitize keyword list or map validates to every default sanitize option" do
    defaults = Map.new(Options.default_sanitize_options())

    for given <- [[], %{}, Options.default_sanitize_options(), defaults] do
      assert Options.validate!(sanitize: given).sanitize == defaults
    end
  end

  test "a partial sanitize keyword list or map merges over the default sanitize options" do
    defaults = Map.new(Options.default_sanitize_options())

    for given <- [[add_tags: ["video"], link_rel: nil], %{add_tags: ["video"], link_rel: nil}] do
      assert Options.validate!(sanitize: given).sanitize == %{defaults | add_tags: ["video"], link_rel: nil}
    end
  end

  test ":add_allowed_classes takes class out of :tag_attributes for its tag only" do
    tag_attributes = Options.validate!(sanitize: [add_allowed_classes: %{"span" => ["y"]}]).sanitize.tag_attributes
    assert {tag_attributes["span"], tag_attributes["code"]} == {["style", "data-line"], ["class", "style", "translate", "tabindex"]}
  end

  test "an unknown sanitize option is refused with its key under :sanitize" do
    assert {:error, %NimbleOptions.ValidationError{keys_path: [:sanitize], key: [:nope]}} = Options.validate(sanitize: [nope: 1])
  end

  test "the message for an unknown sanitize option lists the valid options under :sanitize" do
    assert {:error, error} = Options.validate(sanitize: [nope: 1])
    assert Exception.message(error) =~ ~r/^unknown options \[:nope\], valid options are: .* \(in options \[:sanitize\]\)$/
  end

  test "an invalid sanitize option value is refused with its key under :sanitize" do
    assert {:error, %NimbleOptions.ValidationError{keys_path: [:sanitize], key: :add_tags}} = Options.validate(%{sanitize: [add_tags: 1]})

    for given <- [
          [add_tags: [<<255>>]],
          [link_rel: <<255>>],
          [tag_attributes: %{<<255>> => []}],
          [url_relative: {:nope, "x"}],
          [tags: nil],
          [add_tags: [nil]]
        ] do
      [{key, _value}] = given
      assert {^given, {:error, %NimbleOptions.ValidationError{keys_path: [:sanitize], key: ^key}}} = {given, Options.validate(sanitize: given)}
    end
  end

  test "nil and a root rewrite are valid sanitize option values" do
    for given <- [[link_rel: nil], [id_prefix: nil], [filter_style_properties: nil], [url_relative: {:rewrite_with_root, {"a", "b"}}]] do
      assert {:ok, _options} = Options.validate(sanitize: given)
    end
  end

  test "a struct or a tuple holding one as sanitize returns an error under :sanitize instead of raising" do
    for given <- [%URI{}, 1..3, {:custom, %URI{}}] do
      assert {^given, {:error, %NimbleOptions.ValidationError{keys_path: [], key: :sanitize}}} = {given, Options.validate(sanitize: given)}
      assert {:error, %NimbleOptions.ValidationError{keys_path: [], key: :sanitize}} = Options.validate_sanitize(given)
    end
  end

  test "a struct or an improper list in a sanitize option returns an error under that option instead of raising" do
    for given <- [
          [tag_attributes: %URI{}],
          [add_allowed_classes: %URI{}],
          [tag_attribute_values: %{"a" => %URI{}}],
          %{tags: [%URI{}]},
          [add_tags: ["a" | "b"]],
          [tag_attributes: %{"a" => ["x" | "y"]}]
        ] do
      [{key, _value}] = Enum.to_list(given)
      assert {^given, {:error, %NimbleOptions.ValidationError{keys_path: [:sanitize], key: ^key}}} = {given, Options.validate(sanitize: given)}
      assert {:error, %NimbleOptions.ValidationError{keys_path: [:sanitize], key: ^key}} = Options.validate_sanitize(given)
    end
  end

  test "sanitize options that panic ammonia are refused with a message naming the conflict" do
    for {given, expected} <- [
          {[add_generic_attributes: ["rel"]], "`rel` is allowed on every tag by :generic_attributes"},
          {[add_tag_attributes: %{"a" => ["rel"]}], "`rel` is allowed on `a` by :tag_attributes"},
          {[set_tag_attribute_value: %{"a" => %{"rel" => "x"}}], "`rel` is set on `a` by :set_tag_attribute_values"},
          {[allowed_classes: %{"a" => ["k"]}, add_generic_attributes: ["class"]], "`class` is allowed on every tag by :generic_attributes"},
          {[allowed_classes: %{"a" => ["k"]}, add_tag_attributes: %{"a" => ["class"]}], "`class` is allowed on `a` by :tag_attributes"},
          {[add_tags: ["script"]], "`script` is in :tags and in :clean_content_tags"},
          {[add_clean_content_tags: ["p"]], "`p` is in :tags and in :clean_content_tags"},
          {[add_tag_attributes: %{"script" => ["src"]}, rm_tag_attributes: %{"script" => ["src"]}],
           "`script` is in :clean_content_tags and has an entry"}
        ] do
      assert {^given, {:error, %NimbleOptions.ValidationError{keys_path: [], key: :sanitize} = error}} = {given, Options.validate(sanitize: given)}
      assert Exception.message(error) =~ expected
    end
  end

  test "sanitize options that correct an ammonia conflict are accepted" do
    for given <- [
          [add_generic_attributes: ["rel"], link_rel: nil],
          [set_tag_attribute_value: %{"a" => %{"rel" => "x"}}, rm_set_tag_attribute_value: %{"a" => "rel"}],
          [allowed_classes: %{"code" => ["language-elixir"]}],
          [add_tags: ["script"], rm_clean_content_tags: ["script"]],
          [add_tags: ["style"], rm_clean_content_tags: ["style"]],
          [tags: ["div"], set_tag_attribute_values: %{"a" => %{"rel" => "v"}}],
          [rm_tags: ["p"], add_clean_content_tags: ["p"]]
        ] do
      assert {^given, {:ok, _sanitize}} = {given, Options.validate_sanitize(given)}
    end
  end

  test "sanitize takes :clean as an atom" do
    assert Options.validate!(sanitize: :clean).sanitize == :clean
  end

  test "sanitize takes :default as :clean" do
    assert Options.validate!(sanitize: :default).sanitize == :clean
    assert Options.validate_sanitize(:default) == {:ok, :clean}
  end

  test "sanitize refuses {:custom, map} with a message listing the accepted values" do
    message = "invalid value for :sanitize option: expected nil, false, :clean, a keyword list or a map of sanitize options, got: {:custom, %{}}"
    assert {:error, %NimbleOptions.ValidationError{keys_path: [], key: :sanitize} = error} = Options.validate(sanitize: {:custom, %{}})
    assert Exception.message(error) == message
  end

  test "the message for a struct as sanitize names its module" do
    assert {:error, error} = Options.validate(sanitize: %URI{host: "secret.example"})
    assert Exception.message(error) =~ ~r/got: a %URI\{\} struct$/
  end

  test "the message for a struct nested in sanitize names the value holding its module" do
    assert {:error, error} = Options.validate(sanitize: {:custom, %URI{host: "secret.example"}})
    assert Exception.message(error) =~ ~r/got: a value holding a %URI\{\} struct$/
  end

  test "the message for a struct nested in sanitize does not show its fields" do
    assert {:error, error} = Options.validate(sanitize: {:custom, %URI{host: "secret.example"}})
    refute Exception.message(error) =~ "secret"
  end

  test "clean_sanitize_options/0 has no style filter" do
    assert Options.clean_sanitize_options()[:filter_style_properties] == nil
  end

  test "clean_sanitize_options/0 has the default tag attributes without code, div, pre and span" do
    clean = Options.clean_sanitize_options()
    defaults = Map.new(Options.default_sanitize_options())

    assert Map.keys(defaults.tag_attributes) -- Map.keys(clean[:tag_attributes]) == ["code", "div", "pre", "span"]
    assert map_size(clean[:tag_attributes]) == 18
  end

  test "clean_sanitize_options/0 validates to the defaults with its tag attributes and no style filter" do
    clean = Options.clean_sanitize_options()
    defaults = Map.new(Options.default_sanitize_options())

    assert Options.validate!(sanitize: clean).sanitize == %{defaults | tag_attributes: clean[:tag_attributes], filter_style_properties: nil}
  end

  test "an option refused for a struct carries the option's value" do
    assert {:error, %NimbleOptions.ValidationError{key: :add_tags, value: [%URI{}]}} = Options.validate(sanitize: [add_tags: [%URI{}]])
  end

  test "validate_sanitize/1 returns what validate/1 puts in the struct" do
    for given <- [
          nil,
          false,
          :clean,
          :default,
          {:custom, %{}},
          [],
          [add_tags: ["video"]],
          %{link_rel: nil},
          [nope: 1],
          [add_tags: 1],
          "x",
          %{"a" => 1}
        ] do
      expected =
        case Options.validate(sanitize: given) do
          {:ok, options} -> {:ok, options.sanitize}
          {:error, error} -> {:error, error}
        end

      assert {given, Options.validate_sanitize(given)} == {given, expected}
    end
  end

  property "validate/1 returns what NimbleOptions.validate/2 alone returns over schema/0 for keyword lists" do
    check all(options <- options(false), max_runs: 2_000) do
      assert {options, result(Options.validate(options))} == {options, result(nimble(options))}
    end
  end

  property "validate/1 returns what the NimbleOptions fallback returns for every options shape" do
    check all(options <- options(true), max_runs: 3_000) do
      assert {options, result(Options.validate(options))} == {options, result(Options.validate_with_schema(options))}
    end
  end

  defp options(shapes?) do
    wrong = member_of([true, nil, "x", <<255>>, -1, 3, 2 ** 64, :dash, :semantic, :zzz, 1.0])
    tail = member_of([nil, :x, %{strikethrough: true}, %{parse: []}, [table: true]])

    shape = fn pairs ->
      unique = map(pairs, &Enum.uniq_by(&1, fn {key, _value} -> key end))

      if shapes? do
        frequency([
          {6, pairs},
          {3, map(pairs, &Map.new/1)},
          {1, bind(pairs, fn pairs -> map(tail, &(pairs ++ &1)) end)}
        ])
      else
        unique
      end
    end

    group = fn group ->
      pairs =
        for {key, spec} <- Map.fetch!(@contract, group) do
          tuple({constant(key), frequency([{7, valid(spec)}, {1, wrong}])})
        end

      pairs = list_of(frequency([{20, one_of(pairs)}, {1, tuple({constant(:nope), boolean()})}]), max_length: 8)
      junk = if shapes?, do: member_of([nil, "x", 1]), else: member_of(["x", 1])
      full = if shapes?, do: [{4, map(pairs, &Map.merge(Map.fetch!(Options.validate!([]), group), Map.new(&1)))}], else: []
      {constant(group), frequency([{20, shape.(pairs)}, {1, junk} | full])}
    end

    sanitize = [
      nil,
      false,
      :default,
      :clean,
      :x,
      {:custom, %{}},
      {:custom, %{a: 1}},
      {:custom, %{"a" => 1}},
      [a: 1],
      "x",
      [],
      [add_tags: ["video"]],
      [add_tags: 1],
      [link_rel: nil, strip_comments: false]
    ]

    sanitize = if shapes?, do: [[{:a, 1} | :x] | sanitize], else: sanitize

    top = [
      {4, group.(:extension)},
      {2, group.(:parse)},
      {4, group.(:render)},
      {1, group.(:budget)},
      {1, {constant(:syntax_highlight), member_of([nil, false, true, [engine: :lumis], [engine: :x], %{inline_code: true}, %{"engine" => 1}])}},
      {1, {constant(:sanitize), member_of(sanitize)}},
      {1, {constant(:nope), constant(1)}}
    ]

    top
    |> Enum.map(fn {weight, generator} -> {weight, tuple(generator)} end)
    |> frequency()
    |> list_of(max_length: 4)
    |> shape.()
    |> filter(&(is_list(&1) or is_map(&1)))
  end

  defp valid(spec) do
    case {spec[:type], spec[:default]} do
      {:boolean, _default} -> boolean()
      {:string, _default} -> one_of([constant(nil), string(:utf8)])
      {{:enum, atoms}, _default} -> member_of(atoms)
      {{:integer, first..last//1}, nil} -> one_of([constant(nil), integer(first..min(last, 1000)), constant(last)])
      {{:integer, first..last//1}, _default} -> one_of([integer(first..min(last, 1000)), constant(last)])
    end
  end

  defp traced_calls(fun) do
    tracer = spawn_link(fn -> collect([]) end)

    Code.ensure_loaded!(NimbleOptions)
    assert :erlang.trace_pattern({NimbleOptions, :validate, 2}, true, [:local]) == 1
    :erlang.trace(self(), true, [:call, {:tracer, tracer}])

    try do
      fun.()
      calls(tracer)
    after
      :erlang.trace(self(), false, [:call])
      :erlang.trace_pattern({NimbleOptions, :validate, 2}, false, [:local])
    end
  end

  defp collect(calls) do
    receive do
      {:trace, _pid, :call, {module, function, args}} ->
        collect([{module, function, length(args)} | calls])

      {:calls, from, ref} ->
        send(from, {ref, Enum.reverse(calls)})
        collect([])
    end
  end

  defp calls(tracer) do
    delivered = :erlang.trace_delivered(self())
    assert_receive {:trace_delivered, _pid, ^delivered}
    ref = make_ref()
    send(tracer, {:calls, self(), ref})
    assert_receive {^ref, calls}
    calls
  end

  defp nimble(options) do
    with {:ok, validated} <- NimbleOptions.validate(options, Options.schema()),
         {:ok, sanitize} <- nimble_sanitize(Keyword.fetch!(validated, :sanitize)) do
      groups = Map.new(@groups, &{&1, Map.new(Keyword.fetch!(validated, &1))})
      {:ok, struct!(Options, Map.merge(groups, %{syntax_highlight: Keyword.fetch!(validated, :syntax_highlight), sanitize: sanitize}))}
    end
  end

  defp nimble_sanitize(sanitize) when is_list(sanitize) do
    case NimbleOptions.validate(sanitize, Options.schema(:sanitize)) do
      {:ok, _validated} -> {:ok, Map.merge(Map.new(NimbleOptions.validate!([], Options.schema(:sanitize))), Map.new(sanitize))}
      {:error, error} -> {:error, %{error | keys_path: [:sanitize | error.keys_path]}}
    end
  end

  defp nimble_sanitize(sanitize), do: {:ok, sanitize}

  defp result({:ok, %Options{} = options}), do: {:ok, options}
  defp result({:error, %NimbleOptions.ValidationError{keys_path: keys_path, key: key, message: message}}), do: {:error, keys_path, key, message}
end
