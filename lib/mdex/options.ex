defmodule MDEx.Options do
  @contract_path Path.expand("../../priv/options.exs", __DIR__)
  @external_resource @contract_path
  {contract, _binding} = Code.eval_file(@contract_path)

  @contract contract
  @groups [:extension, :parse, :render, :budget]

  nil? = fn spec -> spec[:default] == nil or spec[nil] == true end

  nimble_type = fn
    _nimble_type, :boolean -> :boolean
    _nimble_type, :string -> {:custom, __MODULE__, :utf8, []}
    _nimble_type, {:enum, atoms} -> {:in, atoms}
    _nimble_type, {:integer, range} -> {:in, range}
    nimble_type, {:list, type} -> {:list, nimble_type.(nimble_type, type)}
    nimble_type, {:map, key, value} -> {:map, nimble_type.(nimble_type, key), nimble_type.(nimble_type, value)}
    nimble_type, {:tuple, types} -> {:tuple, Enum.map(types, &nimble_type.(nimble_type, &1))}
    nimble_type, {:or, types} -> {:or, Enum.map(types, &nimble_type.(nimble_type, &1))}
  end

  union = fn types -> types |> Enum.reverse() |> Enum.reduce(&{:|, [], [&1, &2]}) end

  spec_type = fn
    _spec_type, :boolean -> quote(do: boolean())
    _spec_type, :string -> quote(do: String.t())
    _spec_type, {:enum, atoms} -> union.(atoms)
    _spec_type, {:integer, _range} -> quote(do: non_neg_integer())
    spec_type, {:list, type} -> [spec_type.(spec_type, type)]
    spec_type, {:map, key, value} -> {:%{}, [], [{{:optional, [], [spec_type.(spec_type, key)]}, spec_type.(spec_type, value)}]}
    spec_type, {:tuple, types} -> {:{}, [], Enum.map(types, &spec_type.(spec_type, &1))}
    spec_type, {:or, types} -> union.(Enum.map(types, &spec_type.(spec_type, &1)))
  end

  value_type = fn spec ->
    type = spec_type.(spec_type, spec[:type])
    if nil?.(spec), do: {:|, [], [type, nil]}, else: type
  end

  @group_schemas Map.new(@groups ++ [:sanitize], fn group ->
                   schema =
                     for {key, spec} <- Map.fetch!(contract, group) do
                       type = nimble_type.(nimble_type, spec[:type])
                       type = if nil?.(spec), do: {:or, [type, nil]}, else: type
                       {key, [type: type, type_spec: value_type.(spec), default: spec[:default], doc: spec[:doc]]}
                     end

                   {group, schema}
                 end)

  sanitize_schema = Enum.map(@group_schemas.sanitize, fn {key, spec} -> {key, Keyword.delete(spec, :default)} end)
  @sanitize_schema NimbleOptions.new!(sanitize_schema)
  @sanitize_key_schemas Map.new(sanitize_schema, fn {key, spec} -> {key, NimbleOptions.new!([{key, spec}])} end)
  @default_sanitize_options contract.sanitize |> Enum.map(fn {key, spec} -> {key, spec[:default]} end) |> Enum.reverse()
  @default_sanitize Map.new(@default_sanitize_options)
  @clean_sanitize_options [tag_attributes: Map.drop(@default_sanitize.tag_attributes, ~w(code div pre span)), filter_style_properties: nil]
  @default_sanitize_sets %{
    tags: MapSet.new(@default_sanitize.tags),
    clean_content_tags: MapSet.new(@default_sanitize.clean_content_tags),
    generic_attributes: MapSet.new(@default_sanitize.generic_attributes),
    tag_attributes: Map.new(@default_sanitize.tag_attributes, fn {tag, values} -> {tag, MapSet.new(values)} end),
    allowed_classes: %{}
  }
  @conflict_keys ~w(tags add_tags rm_tags clean_content_tags add_clean_content_tags rm_clean_content_tags generic_attributes add_generic_attributes
                    rm_generic_attributes tag_attributes add_tag_attributes rm_tag_attributes allowed_classes add_allowed_classes rm_allowed_classes
                    set_tag_attribute_values set_tag_attribute_value rm_set_tag_attribute_value link_rel)a

  group_schema = &Map.fetch!(@group_schemas, &1)

  @schema NimbleOptions.new!(
            extension: [
              type: :keyword_list,
              keys: group_schema.(:extension),
              default: [],
              doc:
                "Extensions, as a keyword list, a map or `nil`. See comrak's [Extension](https://docs.rs/comrak/1.4.0/comrak/options/struct.Extension.html)."
            ],
            parse: [
              type: :keyword_list,
              keys: group_schema.(:parse),
              default: [],
              doc:
                "Parsing behavior, as a keyword list, a map or `nil`. See comrak's [Parse](https://docs.rs/comrak/1.4.0/comrak/options/struct.Parse.html)."
            ],
            render: [
              type: :keyword_list,
              keys: group_schema.(:render),
              default: [],
              doc:
                "Rendering behavior, as a keyword list, a map or `nil`. See comrak's [Render](https://docs.rs/comrak/1.4.0/comrak/options/struct.Render.html)."
            ],
            syntax_highlight: [
              type: {:or, [{:custom, __MODULE__, :syntax_highlight, []}, nil, {:in, [false]}]},
              default: nil,
              doc:
                "Syntax highlighting of code blocks, as a keyword list or a map with `:engine` (`:lumis`, `:syntect` or `:makeup`), `:opts` and `:inline_code`. Only `:engine` and `:inline_code` are checked here, and the parser reads `:opts`. A parser returns `MDEx.SyntaxHighlightError` for an `:engine` it does not have."
            ],
            sanitize: [
              type: {:custom, __MODULE__, :sanitize_value, []},
              type_spec: quote(do: MDEx.Options.sanitize_input()),
              default: nil,
              doc:
                "Sanitizes the HTML: a keyword list or a map of the [sanitize options](#module-sanitize-options) merged over `default_sanitize_options/0`, or `:clean` for ammonia's own allowlists, `ammonia::clean`. `clean_sanitize_options/0` holds the list equal to `:clean`. `nil` and `false` turn it off. A parser that does not sanitize returns `MDEx.UnsupportedOptionError` for any other value."
            ],
            budget: [
              type: :keyword_list,
              keys: group_schema.(:budget),
              default: [],
              doc:
                "Limits on the parse, as a keyword list, a map or `nil`. A parser without limits returns `MDEx.UnsupportedOptionError` when a limit is set to anything but `0` or `nil`."
            ]
          )

  @moduledoc """
  The options struct shared by MDEx and every parser, built from `priv/options.exs`.

  Validate options once with `validate!/1` and pass the struct to every call
  of MDEx or of a parser:

      options = MDEx.Options.validate!(extension: [table: true])
      MDExNative.to_html(markdown, options)

  Each option left out holds comrak's default. A parser's `c:MDEx.Parser.validate_options/1`
  returns this struct.

  A keyword list or a map works too, and is validated on each call. An invalid option returns
  `{:error, %NimbleOptions.ValidationError{}}`.

  ## Options

  #{NimbleOptions.docs(@schema)}

  ## Sanitize options

  #{NimbleOptions.docs(@group_schemas.sanitize)}
  """

  group_type = fn group -> {:%{}, [], for({key, spec} <- Map.fetch!(contract, group), do: {key, value_type.(spec)})} end

  @typedoc "A group of options in `priv/options.exs`."
  @type group :: :extension | :parse | :render | :budget | :sanitize

  @typedoc "The `extension:` options."
  @type extension :: unquote(group_type.(:extension))

  @typedoc "The `parse:` options."
  @type parse :: unquote(group_type.(:parse))

  @typedoc "The `render:` options."
  @type render :: unquote(group_type.(:render))

  @typedoc "The `budget:` options."
  @type budget :: unquote(group_type.(:budget))

  @typedoc "The `syntax_highlight:` option."
  @type syntax_highlight :: keyword() | map() | false | nil

  @typedoc "The sanitize options, merged over `default_sanitize_options/0`."
  @type sanitize_options :: unquote(group_type.(:sanitize))

  @typedoc "One sanitize option, such as `add_tags: [\"video\"]`."
  @type sanitize_option :: unquote(NimbleOptions.option_typespec(@group_schemas.sanitize))

  @typedoc "The validated `sanitize:` option."
  @type sanitize :: sanitize_options() | :clean | false | nil

  @typedoc "The `sanitize:` option as given: some of the sanitize options as a keyword list or a map."
  @type sanitize_input ::
          sanitize()
          | [sanitize_option()]
          | unquote({:%{}, [], for({key, spec} <- contract.sanitize, do: {{:optional, [], [key]}, value_type.(spec)})})

  @typedoc "The validated options."
  @type t :: %__MODULE__{
          extension: extension(),
          parse: parse(),
          render: render(),
          syntax_highlight: syntax_highlight(),
          sanitize: sanitize(),
          budget: budget()
        }

  @typep not_options :: atom() | number() | bitstring() | tuple() | pid() | port() | reference() | fun()

  @typep value :: not_options() | list() | map()

  @typedoc "One option, such as `extension: [table: true]`."
  @type option :: unquote(NimbleOptions.option_typespec(@schema))

  @typedoc "Options as a struct, a keyword list or a map with atom keys."
  @type input :: t() | [option()] | map()

  defaults = Map.new(@groups, fn group -> {group, Map.new(Map.fetch!(contract, group), fn {key, spec} -> {key, spec[:default]} end)} end)

  defstruct extension: defaults.extension,
            parse: defaults.parse,
            render: defaults.render,
            syntax_highlight: nil,
            sanitize: nil,
            budget: defaults.budget

  @doc """
  The options contract, `priv/options.exs`, as a map of its groups and `:cases`.

  Each option of a group has a `:type`, a `:default` and a `:doc`. The types are:

    * `:boolean` - `true` or `false`.
    * `:string` - a UTF-8 binary.
    * `{:enum, atoms}` - one of the atoms.
    * `{:integer, range}` - an integer in the range.
    * `{:list, type}` - a list whose elements are of the type.
    * `{:map, key_type, value_type}` - a map whose keys and values are of the types.
    * `{:tuple, types}` - a tuple whose elements are of the types, in order.
    * `{:or, types}` - a value of any one of the types.

  An option also takes `nil` when its default is `nil` or it sets `nil: true`. Elements of a list,
  tuple or `{:or, types}`, and keys and values of a map, never take `nil`.
  """
  @spec contract() :: %{required(atom()) => keyword()}
  def contract, do: @contract

  @doc """
  The `NimbleOptions` schema of the options.
  """
  @spec schema() :: NimbleOptions.t()
  def schema, do: @schema

  @doc """
  The `NimbleOptions` schema of one group, such as `:extension`, as a keyword list of its options
  with their types, typespecs, defaults and docs.
  """
  @spec schema(group()) :: [{atom(), keyword()}]
  def schema(group) when is_map_key(@group_schemas, group), do: Map.fetch!(@group_schemas, group)

  @doc """
  The default sanitize options, which `sanitize: []` and every sanitize keyword list or map are merged over.
  """
  @spec default_sanitize_options() :: [sanitize_option()]
  def default_sanitize_options, do: @default_sanitize_options

  @doc """
  The sanitize options that give the same HTML as `sanitize: :clean`, ammonia's own allowlists:
  `default_sanitize_options/0` without `class`, `style` and the other attributes MDEx allows on
  `code`, `div`, `pre` and `span`, and without a filter of style properties.

  Merge keys over it to change ammonia's allowlists, such as
  `Keyword.merge(MDEx.Options.clean_sanitize_options(), add_tags: ["video"])`.
  """
  @spec clean_sanitize_options() :: [sanitize_option()]
  def clean_sanitize_options, do: @clean_sanitize_options

  @doc """
  Validates the `sanitize:` option alone, as `validate/1` does, and returns what the struct holds.
  """
  @spec validate_sanitize(sanitize_input()) :: {:ok, sanitize()} | {:error, NimbleOptions.ValidationError.t()}
  def validate_sanitize(value) do
    case sanitize(value) do
      {:ok, sanitize} -> {:ok, sanitize}
      _invalid -> validate_with_schema(sanitize: value)
    end
  end

  @doc """
  Validates `options` and returns them as a struct, with comrak's default for every option left out.
  """
  @spec validate(input()) :: {:ok, t()} | {:error, NimbleOptions.ValidationError.t()}
  def validate(%__MODULE__{} = options), do: {:ok, options}

  def validate(%module{}) do
    {:error,
     %NimbleOptions.ValidationError{
       keys_path: [],
       value: module,
       message: "expected a keyword list, a map with atom keys or a %MDEx.Options{} struct, got a %#{inspect(module)}{} struct"
     }}
  end

  def validate(options) when is_list(options) or is_map(options) do
    case put_all(pairs(options), %__MODULE__{}) do
      {:ok, validated} -> {:ok, validated}
      :error -> validate_with_schema(options)
    end
  end

  def validate(options), do: validate_with_schema(options)

  @doc """
  Same as `validate/1`, but raises `NimbleOptions.ValidationError`.
  """
  @spec validate!(input()) :: t()
  def validate!(options) do
    case validate(options) do
      {:ok, validated} -> validated
      {:error, error} -> raise error
    end
  end

  @spec put_all(maybe_improper_list({value(), value()}, value()) | value(), t()) :: {:ok, t()} | :error
  defp put_all([], acc), do: {:ok, acc}

  defp put_all([{key, value} | rest], acc) do
    case put(key, value, acc) do
      {:ok, acc} -> put_all(rest, acc)
      :error -> :error
    end
  end

  defp put_all(_options, _acc), do: :error

  @spec pairs(map() | nil | other) :: [{value(), value()}] | other when other: value()
  defp pairs(nil), do: []
  defp pairs(map) when is_map(map), do: Map.to_list(map)
  defp pairs(value), do: value

  @spec put(value(), value(), t()) :: {:ok, t()} | :error
  defp put(group, map, acc) when group in @groups and is_map(map) do
    defaults = group_defaults(group)

    cond do
      not :maps.fold(fn key, value, valid -> valid and valid?(group, key, value) end, true, map) -> :error
      map_size(map) == map_size(defaults) -> {:ok, %{acc | group => map}}
      true -> {:ok, %{acc | group => Map.merge(defaults, map)}}
    end
  end

  defp put(group, value, acc) when group in @groups do
    case put_group(group, pairs(value), group_defaults(group)) do
      {:ok, map} -> {:ok, %{acc | group => map}}
      :error -> :error
    end
  end

  defp put(:syntax_highlight, value, acc) when value in [nil, false], do: {:ok, %{acc | syntax_highlight: value}}

  defp put(:syntax_highlight, value, acc) when is_list(value) or is_map(value) do
    case syntax_highlight(value) do
      {:ok, value} -> {:ok, %{acc | syntax_highlight: value}}
      {:error, _message} -> :error
    end
  end

  defp put(:sanitize, value, acc) do
    case sanitize(value) do
      {:ok, sanitize} -> {:ok, %{acc | sanitize: sanitize}}
      _invalid -> :error
    end
  end

  defp put(_key, _value, _acc), do: :error

  @spec put_group(atom(), value(), map()) :: {:ok, map()} | :error
  defp put_group(_group, [], acc), do: {:ok, acc}

  defp put_group(group, [{key, value} | rest], acc) do
    if valid?(group, key, value), do: put_group(group, rest, %{acc | key => value}), else: :error
  end

  defp put_group(_group, _value, _acc), do: :error

  @spec group_defaults(atom()) :: map()
  for group <- @groups do
    defp group_defaults(unquote(group)), do: unquote(Macro.escape(Map.fetch!(defaults, group)))
  end

  @spec valid?(atom(), value(), value()) :: boolean()
  for group <- @groups, {key, spec} <- Map.fetch!(contract, group) do
    case spec[:type] do
      :boolean ->
        defp valid?(unquote(group), unquote(key), value) when is_boolean(value), do: true

      :string ->
        defp valid?(unquote(group), unquote(key), nil), do: true
        defp valid?(unquote(group), unquote(key), value) when is_binary(value), do: String.valid?(value)

      {:enum, atoms} ->
        defp valid?(unquote(group), unquote(key), value) when value in unquote(atoms), do: true

      {:integer, first..last//1} ->
        if spec[:default] == nil, do: defp(valid?(unquote(group), unquote(key), nil), do: true)

        defp valid?(unquote(group), unquote(key), value) when is_integer(value) and value >= unquote(first) and value <= unquote(last),
          do: true
    end
  end

  defp valid?(_group, _key, _value), do: false

  @doc false
  @spec validate_with_schema([option()] | map() | not_options()) :: {:ok, t()} | {:error, NimbleOptions.ValidationError.t()}
  def validate_with_schema(options) do
    case if(is_nil(options), do: :error, else: to_keyword(options)) do
      {:ok, options} ->
        options |> Enum.map(&group/1) |> validate_grouped()

      :error ->
        {:error,
         %NimbleOptions.ValidationError{
           keys_path: [],
           value: options,
           message: "expected a keyword list or a map with atom keys, got: #{inspect(options)}"
         }}
    end
  end

  @spec validate_grouped([{value(), value()}]) :: {:ok, t()} | {:error, NimbleOptions.ValidationError.t()}
  defp validate_grouped(grouped) do
    case Enum.find(grouped, fn {key, value} -> (is_list(value) and List.improper?(value)) or (key in @groups and is_struct(value)) end) do
      {key, %module{}} ->
        {:error,
         %NimbleOptions.ValidationError{
           key: key,
           keys_path: [],
           value: module,
           message: "expected a keyword list, a map with atom keys or nil for #{inspect(key)}, got a %#{inspect(module)}{} struct"
         }}

      nil ->
        with {:ok, validated} <- NimbleOptions.validate(grouped, @schema),
             {:ok, sanitize} <- sanitize(Keyword.fetch!(validated, :sanitize)) do
          {:ok, %{to_struct(validated) | sanitize: sanitize}}
        end

      {key, value} ->
        {:error,
         %NimbleOptions.ValidationError{
           key: key,
           keys_path: [],
           value: value,
           message: "expected a keyword list for #{inspect(key)}, got: #{inspect(value)}"
         }}
    end
  end

  @spec sanitize(value()) :: {:ok, sanitize()} | {:error, NimbleOptions.ValidationError.t()} | :error
  defp sanitize(value) when value === @default_sanitize_options or value === @default_sanitize, do: {:ok, @default_sanitize}
  defp sanitize(value) when value in [nil, false, :clean], do: {:ok, value}
  defp sanitize(:default), do: {:ok, :clean}

  defp sanitize(map) when is_map(map) and not is_struct(map) do
    if Enum.all?(Map.keys(map), &is_atom/1), do: sanitize_options(Map.to_list(map)), else: :error
  end

  defp sanitize(list) when is_list(list) do
    if Keyword.keyword?(list), do: sanitize_options(list), else: :error
  end

  defp sanitize(_value), do: :error

  @spec sanitize_options([{atom(), value()}]) :: {:ok, sanitize_options()} | {:error, NimbleOptions.ValidationError.t()}
  defp sanitize_options(pairs) do
    case Enum.find_value(pairs, &refused_option/1) do
      {key, value, reason} ->
        {:error,
         %NimbleOptions.ValidationError{
           key: key,
           keys_path: [:sanitize],
           value: value,
           message: "invalid value for #{inspect(key)} option: #{reason}"
         }}

      nil ->
        if valid_sanitize?(pairs, %{}) do
          pairs |> sanitize_defaults() |> Map.merge(Map.new(pairs)) |> check_sanitize_conflict(pairs)
        else
          {:error, error} = NimbleOptions.validate(pairs, @sanitize_schema)
          {:error, %{error | keys_path: [:sanitize | error.keys_path]}}
        end
    end
  end

  @spec refused_option({atom(), value()}) :: {atom(), value(), String.t()} | nil
  defp refused_option({key, value}) do
    with true <- is_map_key(@sanitize_key_schemas, key) and value !== Map.fetch!(@default_sanitize, key),
         reason when is_binary(reason) <- refused(value) do
      {key, value, reason}
    else
      _accepted -> nil
    end
  end

  @spec refused(value()) :: String.t() | nil
  defp refused(%module{}), do: "expected no struct, got a %#{inspect(module)}{} struct"
  defp refused(map) when is_map(map), do: map |> Map.to_list() |> refused()
  defp refused([]), do: nil
  defp refused([head | tail]) when is_list(tail), do: refused(head) || refused(tail)
  defp refused([_head | _tail]), do: "expected a proper list, got an improper list"
  defp refused(tuple) when is_tuple(tuple), do: tuple |> Tuple.to_list() |> refused()
  defp refused(_value), do: nil

  @spec check_sanitize_conflict(sanitize_options(), [{atom(), value()}]) :: {:ok, sanitize_options()} | {:error, NimbleOptions.ValidationError.t()}
  defp check_sanitize_conflict(sanitize, pairs) do
    message = if Enum.any?(pairs, fn {key, _value} -> key in @conflict_keys end), do: sanitize_conflict(sanitize)

    if message do
      {:error,
       %NimbleOptions.ValidationError{
         key: :sanitize,
         keys_path: [],
         value: Map.new(pairs),
         message: "invalid value for :sanitize option: " <> message
       }}
    else
      {:ok, sanitize}
    end
  end

  @spec sanitize_conflict(sanitize_options()) :: String.t() | nil
  defp sanitize_conflict(sanitize) do
    tags = effective_set(sanitize, :tags, :add_tags, :rm_tags)
    clean_content_tags = effective_set(sanitize, :clean_content_tags, :add_clean_content_tags, :rm_clean_content_tags)
    generic_attributes = effective_set(sanitize, :generic_attributes, :add_generic_attributes, :rm_generic_attributes)
    tag_attributes = effective_map(sanitize, :tag_attributes, :add_tag_attributes, :rm_tag_attributes)
    allowed_classes = effective_map(sanitize, :allowed_classes, :add_allowed_classes, :rm_allowed_classes)

    link_rel_conflict(sanitize, tags, generic_attributes, tag_attributes) ||
      class_conflict(allowed_classes |> Map.keys() |> Enum.sort(), generic_attributes, tag_attributes) ||
      clean_content_conflict(clean_content_tags |> MapSet.to_list() |> Enum.sort(), tags, tag_attributes)
  end

  @spec link_rel_conflict(sanitize_options(), MapSet.t(String.t()), MapSet.t(String.t()), %{optional(String.t()) => MapSet.t(String.t())}) ::
          String.t() | nil
  defp link_rel_conflict(%{link_rel: nil}, _tags, _generic_attributes, _tag_attributes), do: nil

  defp link_rel_conflict(sanitize, tags, generic_attributes, tag_attributes) do
    cond do
      MapSet.member?(generic_attributes, "rel") ->
        "`rel` is allowed on every tag by :generic_attributes while :link_rel sets it on links; remove `rel` or set `link_rel: nil`"

      MapSet.member?(Map.get(tag_attributes, "a", MapSet.new()), "rel") ->
        "`rel` is allowed on `a` by :tag_attributes while :link_rel sets it on links; remove `rel` or set `link_rel: nil`"

      MapSet.member?(tags, "a") and is_map_key(Map.get(set_tag_attribute_values(sanitize), "a", %{}), "rel") ->
        "`rel` is set on `a` by :set_tag_attribute_values while :link_rel sets it on links; remove it or set `link_rel: nil`"

      true ->
        nil
    end
  end

  @spec set_tag_attribute_values(sanitize_options()) :: %{optional(String.t()) => %{optional(String.t()) => String.t()}}
  defp set_tag_attribute_values(sanitize) do
    values = Map.merge(sanitize.set_tag_attribute_values, sanitize.set_tag_attribute_value, fn _tag, values, added -> Map.merge(values, added) end)

    Enum.reduce(sanitize.rm_set_tag_attribute_value, values, fn {tag, attribute}, acc ->
      if is_map_key(acc, tag), do: Map.update!(acc, tag, &Map.delete(&1, attribute)), else: acc
    end)
  end

  @spec class_conflict([String.t()], MapSet.t(String.t()), %{optional(String.t()) => MapSet.t(String.t())}) :: String.t() | nil
  defp class_conflict([], _generic_attributes, _tag_attributes), do: nil

  defp class_conflict(class_tags, generic_attributes, tag_attributes) do
    cond do
      MapSet.member?(generic_attributes, "class") ->
        "`class` is allowed on every tag by :generic_attributes while :allowed_classes filters classes; remove `class` from :generic_attributes"

      tag = Enum.find(class_tags, &MapSet.member?(Map.get(tag_attributes, &1, MapSet.new()), "class")) ->
        "`class` is allowed on `#{tag}` by :tag_attributes while :allowed_classes filters its classes; remove `class` from :tag_attributes for `#{tag}`"

      true ->
        nil
    end
  end

  @spec clean_content_conflict([String.t()], MapSet.t(String.t()), %{optional(String.t()) => MapSet.t(String.t())}) :: String.t() | nil
  defp clean_content_conflict(clean_tags, tags, tag_attributes) do
    cond do
      tag = Enum.find(clean_tags, &MapSet.member?(tags, &1)) ->
        "`#{tag}` is in :tags and in :clean_content_tags; remove it from one of them"

      tag = Enum.find(clean_tags, &is_map_key(tag_attributes, &1)) ->
        "`#{tag}` is in :clean_content_tags and has an entry in :tag_attributes; remove one of them"

      true ->
        nil
    end
  end

  @spec effective_set(sanitize_options(), atom(), atom(), atom()) :: MapSet.t(String.t())
  defp effective_set(sanitize, set, add, rm) do
    base = Map.fetch!(sanitize, set)
    base = if base === Map.fetch!(@default_sanitize, set), do: Map.fetch!(@default_sanitize_sets, set), else: MapSet.new(base)
    base |> MapSet.union(MapSet.new(Map.fetch!(sanitize, add))) |> MapSet.difference(MapSet.new(Map.fetch!(sanitize, rm)))
  end

  @spec effective_map(sanitize_options(), atom(), atom(), atom()) :: %{optional(String.t()) => MapSet.t(String.t())}
  defp effective_map(sanitize, set, add, rm) do
    base = Map.fetch!(sanitize, set)

    base =
      if base === Map.fetch!(@default_sanitize, set),
        do: Map.fetch!(@default_sanitize_sets, set),
        else: Map.new(base, fn {tag, values} -> {tag, MapSet.new(values)} end)

    added =
      Enum.reduce(Map.fetch!(sanitize, add), base, fn {tag, values}, acc ->
        Map.update(acc, tag, MapSet.new(values), &MapSet.union(&1, MapSet.new(values)))
      end)

    Enum.reduce(Map.fetch!(sanitize, rm), added, fn {tag, values}, acc ->
      if is_map_key(acc, tag), do: Map.update!(acc, tag, &MapSet.difference(&1, MapSet.new(values))), else: acc
    end)
  end

  @spec valid_sanitize?([{atom(), value()}], %{optional(atom()) => true}) :: boolean()
  defp valid_sanitize?([], _seen), do: true

  defp valid_sanitize?([{key, _value} = option | rest], seen) when not is_map_key(seen, key) do
    case {@default_sanitize, @sanitize_key_schemas} do
      {%{^key => default}, _schemas} when default === elem(option, 1) ->
        valid_sanitize?(rest, Map.put(seen, key, true))

      {_defaults, %{^key => schema}} ->
        match?({:ok, _validated}, NimbleOptions.validate([option], schema)) and valid_sanitize?(rest, Map.put(seen, key, true))

      {_defaults, %{}} ->
        false
    end
  end

  defp valid_sanitize?(_pairs, _seen), do: false

  @spec sanitize_defaults([{atom(), value()}]) :: sanitize_options()
  defp sanitize_defaults(pairs) do
    class_tags = for {key, classes} <- pairs, key in [:allowed_classes, :add_allowed_classes], tag <- Map.keys(classes), do: tag
    without_class(class_tags)
  end

  @spec without_class([String.t()]) :: sanitize_options()
  defp without_class([]), do: @default_sanitize

  defp without_class(class_tags) do
    tag_attributes =
      Map.new(@default_sanitize.tag_attributes, fn {tag, attributes} ->
        if tag in class_tags, do: {tag, List.delete(attributes, "class")}, else: {tag, attributes}
      end)

    %{@default_sanitize | tag_attributes: tag_attributes}
  end

  @spec to_struct(keyword()) :: t()
  defp to_struct(validated) do
    %__MODULE__{
      extension: Map.new(Keyword.fetch!(validated, :extension)),
      parse: Map.new(Keyword.fetch!(validated, :parse)),
      render: Map.new(Keyword.fetch!(validated, :render)),
      syntax_highlight: Keyword.fetch!(validated, :syntax_highlight),
      sanitize: Keyword.fetch!(validated, :sanitize),
      budget: Map.new(Keyword.fetch!(validated, :budget))
    }
  end

  @spec group({value(), value()}) :: {value(), value()}
  defp group({key, value}) when key in @groups and (is_list(value) or (is_map(value) and not is_struct(value)) or is_nil(value)) do
    case to_keyword(value) do
      {:ok, keyword} -> {key, keyword}
      :error -> {key, value}
    end
  end

  defp group(pair), do: pair

  @spec to_keyword(list() | map() | not_options()) :: {:ok, keyword()} | :error
  defp to_keyword(nil), do: {:ok, []}
  defp to_keyword(map) when is_map(map), do: if(Enum.all?(Map.keys(map), &is_atom/1), do: {:ok, Map.to_list(map)}, else: :error)
  defp to_keyword(list), do: if(Keyword.keyword?(list), do: {:ok, list |> Map.new() |> Map.to_list()}, else: :error)

  @doc false
  @spec syntax_highlight(value()) :: {:ok, keyword() | map()} | {:error, String.t()}
  def syntax_highlight(value) when is_list(value) or is_map(value) do
    with {:ok, keyword} <- to_keyword(value),
         true <- Keyword.get(keyword, :engine) in [nil, :lumis, :syntect, :makeup],
         true <- Keyword.get(keyword, :inline_code) in [nil, true, false] do
      {:ok, value}
    else
      _ ->
        {:error, "expected a keyword list or a map with :engine as :lumis, :syntect or :makeup and :inline_code as a boolean, got: #{inspect(value)}"}
    end
  end

  def syntax_highlight(value), do: {:error, "expected a keyword list or a map, got: #{inspect(value)}"}

  @doc false
  @spec sanitize_value(value()) :: {:ok, :clean | keyword() | map() | false | nil} | {:error, String.t()}
  def sanitize_value(value) when value in [nil, false, :clean], do: {:ok, value}
  def sanitize_value(:default), do: {:ok, :clean}
  def sanitize_value(map) when is_map(map) and not is_struct(map), do: sanitize_map(map)

  def sanitize_value(list) when is_list(list) do
    if Keyword.keyword?(list), do: {:ok, list}, else: {:error, sanitize_message(list)}
  end

  def sanitize_value(value), do: {:error, sanitize_message(value)}

  @spec sanitize_map(map()) :: {:ok, map()} | {:error, String.t()}
  defp sanitize_map(map) do
    if Enum.all?(Map.keys(map), &is_atom/1), do: {:ok, map}, else: {:error, sanitize_message(map)}
  end

  @spec sanitize_message(value()) :: String.t()
  defp sanitize_message(value) do
    got =
      case {value, refused(value)} do
        {%module{}, _reason} -> "a %#{inspect(module)}{} struct"
        {_value, "expected no struct, got " <> struct} -> "a value holding " <> struct
        {_value, _reason} -> inspect(value)
      end

    "expected nil, false, :clean, a keyword list or a map of sanitize options, got: " <> got
  end

  @doc false
  @spec utf8(value()) :: {:ok, String.t()} | {:error, String.t()}
  def utf8(value) when is_binary(value) do
    if String.valid?(value), do: {:ok, value}, else: {:error, "expected a UTF-8 string, got: #{inspect(value)}"}
  end

  def utf8(value), do: {:error, "expected a string, got: #{inspect(value)}"}
end
