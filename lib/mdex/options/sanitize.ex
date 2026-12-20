defmodule MDEx.Options.Sanitize do
  @moduledoc false

  @default_filter_style_properties ~w(
    -webkit-user-select user-select
    color background-color
    display float clear overflow overflow-x overflow-y overflow-wrap vertical-align
    width min-width max-width height min-height max-height
    padding padding-top padding-right padding-bottom padding-left
    border border-top border-right border-bottom border-left border-color border-style border-width
    border-top-color border-right-color border-bottom-color border-left-color
    border-top-style border-right-style border-bottom-style border-left-style
    border-top-width border-right-width border-bottom-width border-left-width
    border-radius border-collapse border-spacing
    font font-family font-size font-style font-variant font-weight
    letter-spacing line-height text-align text-transform white-space word-break word-spacing
    text-overflow direction unicode-bidi tab-size hyphens
    text-decoration text-decoration-color text-decoration-line text-decoration-style text-decoration-thickness
    align-content align-items align-self justify-content justify-items justify-self
    flex flex-basis flex-direction flex-flow flex-grow flex-shrink flex-wrap order gap row-gap column-gap
    table-layout caption-side empty-cells list-style-type
  )

  @sanitize_options_schema [
    tags: [
      type: {:list, :string},
      default:
        ~w(a abbr acronym area article aside b bdi bdo blockquote br caption center cite code col colgroup data dd del details dfn div dl dt em figcaption figure footer h1 h2 h3 h4 h5 h6 header hgroup hr i img ins kbd li map mark nav ol p pre q rp rt rtc ruby s samp small span strike strong sub summary sup table tbody td th thead time tr tt u ul var wbr),
      doc: "Sets the tags that are allowed."
    ],
    add_tags: [
      type: {:list, :string},
      default: [],
      doc: "Add additional whitelisted tags without overwriting old ones."
    ],
    rm_tags: [
      type: {:list, :string},
      default: [],
      doc: "Remove already-whitelisted tags."
    ],
    clean_content_tags: [
      type: {:list, :string},
      default: ~w(script style),
      doc: "Sets the tags whose contents will be completely removed from the output."
    ],
    add_clean_content_tags: [
      type: {:list, :string},
      default: [],
      doc: "Add additional blacklisted clean-content tags without overwriting old ones."
    ],
    rm_clean_content_tags: [
      type: {:list, :string},
      default: [],
      doc: "Remove already-blacklisted clean-content tags."
    ],
    tag_attributes: [
      type: {:map, :string, {:list, :string}},
      default: %{
        "a" => ~w(href hreflang),
        "bdo" => ~w(dir),
        "blockquote" => ~w(cite),
        "code" => ~w(class style translate tabindex),
        "div" => ~w(class style data-line),
        "col" => ~w(align char charoff span),
        "colgroup" => ~w(align char charoff span),
        "del" => ~w(cite datetime),
        "hr" => ~w(align size width),
        "img" => ~w(align alt height src width),
        "ins" => ~w(cite datetime),
        "ol" => ~w(start),
        "pre" => ~w(class style),
        "q" => ~w(cite),
        "span" => ~w(class style data-line),
        "table" => ~w(align char charoff summary),
        "tbody" => ~w(align char charoff),
        "td" => ~w(align char charoff colspan headers rowspan),
        "tfoot" => ~w(align char charoff),
        "th" => ~w(align char charoff colspan headers rowspan scope),
        "thead" => ~w(align char charoff),
        "tr" => ~w(align char charoff)
      },
      doc: "Sets the HTML attributes that are allowed on specific tags."
    ],
    add_tag_attributes: [
      type: {:map, :string, {:list, :string}},
      default: %{},
      doc: "Add additional whitelisted tag-specific attributes without overwriting old ones."
    ],
    rm_tag_attributes: [
      type: {:map, :string, {:list, :string}},
      default: %{},
      doc: "Remove already-whitelisted tag-specific attributes."
    ],
    tag_attribute_values: [
      type: {:map, :string, {:map, :string, {:list, :string}}},
      default: %{},
      doc: "Sets the values of HTML attributes that are allowed on specific tags."
    ],
    add_tag_attribute_values: [
      type: {:map, :string, {:map, :string, {:list, :string}}},
      default: %{},
      doc: "Add additional whitelisted tag-specific attribute values without overwriting old ones."
    ],
    rm_tag_attribute_values: [
      type: {:map, :string, {:map, :string, {:list, :string}}},
      default: %{},
      doc: "Remove already-whitelisted tag-specific attribute values."
    ],
    set_tag_attribute_values: [
      type: {:map, :string, {:map, :string, :string}},
      default: %{},
      doc: "Sets the values of HTML attributes that are to be set on specific tags."
    ],
    set_tag_attribute_value: [
      type: {:map, :string, {:map, :string, :string}},
      default: %{},
      doc: "Add an attribute value to set on a specific element."
    ],
    rm_set_tag_attribute_value: [
      type: {:map, :string, :string},
      default: %{},
      doc: "Remove existing tag-specific attribute values to be set."
    ],
    generic_attribute_prefixes: [
      type: {:list, :string},
      default: [],
      doc: "Sets the prefix of attributes that are allowed on any tag."
    ],
    add_generic_attribute_prefixes: [
      type: {:list, :string},
      default: [],
      doc: "Add additional whitelisted attribute prefix without overwriting old ones."
    ],
    rm_generic_attribute_prefixes: [
      type: {:list, :string},
      default: [],
      doc: "Remove already-whitelisted attribute prefixes."
    ],
    generic_attributes: [
      type: {:list, :string},
      default: ~w(lang title),
      doc: "Sets the attributes that are allowed on any tag."
    ],
    add_generic_attributes: [
      type: {:list, :string},
      default: [],
      doc: "Add additional whitelisted attributes without overwriting old ones."
    ],
    rm_generic_attributes: [
      type: {:list, :string},
      default: [],
      doc: "Remove already-whitelisted attributes."
    ],
    url_schemes: [
      type: {:list, :string},
      default: ~w(bitcoin ftp ftps geo http https im irc ircs magnet mailto mms mx news nntp openpgp4fpr sip sms smsto ssh tel url webcal wtai xmpp),
      doc: "Sets the URL schemes permitted on href and src attributes."
    ],
    add_url_schemes: [
      type: {:list, :string},
      default: [],
      doc: "Add additional whitelisted URL schemes without overwriting old ones."
    ],
    rm_url_schemes: [
      type: {:list, :string},
      default: [],
      doc: "Remove already-whitelisted attributes."
    ],
    url_relative: [
      type: {:or, [{:in, [:deny, :passthrough]}, {:tuple, [:atom, :string]}, {:tuple, [:atom, {:tuple, [:string, :string]}]}]},
      type_spec: quote(do: :deny | :passthrough | {atom(), String.t()} | {atom(), {String.t(), String.t()}}),
      default: :passthrough,
      doc: "Configures the behavior for relative URLs: pass-through, resolve-with-base, or deny."
    ],
    link_rel: [
      type: {:or, [:string, nil]},
      default: "noopener noreferrer",
      doc: "Configures a `rel` attribute that will be added on links. Must be `nil` when `rel` is an allowed attribute."
    ],
    allowed_classes: [
      type: {:map, :string, {:list, :string}},
      default: %{},
      doc: "Sets the CSS classes that are allowed on specific tags."
    ],
    add_allowed_classes: [
      type: {:map, :string, {:list, :string}},
      default: %{},
      doc: "Add additional whitelisted classes without overwriting old ones."
    ],
    rm_allowed_classes: [
      type: {:map, :string, {:list, :string}},
      default: %{},
      doc: "Remove already-whitelisted attributes."
    ],
    strip_comments: [
      type: :boolean,
      default: true,
      doc: "Configures the handling of HTML comments."
    ],
    filter_style_properties: [
      type: {:or, [{:list, :string}, nil]},
      default: @default_filter_style_properties,
      doc: """
      Sets the CSS property names allowed in `style` attributes. For security, the
      default list leaves out properties such as `position` and `background-image`.
      Add or remove properties from `MDEx.Options.default_sanitize_options()[:filter_style_properties]`,
      or set to `nil` to allow every CSS property. The Lumis `:html_multi_themes`
      theme variables, such as `--lumis-dark`, are always kept.
      """
    ],
    id_prefix: [
      type: {:or, [:string, nil]},
      default: nil,
      doc: "Prefixes all `id` attribute values with a given string. Note that the tag and attribute themselves must still be whitelisted."
    ]
  ]

  @defaults NimbleOptions.validate!([], @sanitize_options_schema)
  without_defaults = Enum.map(@sanitize_options_schema, fn {key, spec} -> {key, Keyword.delete(spec, :default)} end)
  @schema NimbleOptions.new!(without_defaults)
  @key_schemas Map.new(without_defaults, fn {key, spec} -> {key, NimbleOptions.new!([{key, spec}])} end)

  @type option :: unquote(NimbleOptions.option_typespec(@sanitize_options_schema))

  @spec schema() :: keyword(keyword())
  def schema, do: @sanitize_options_schema

  @spec defaults() :: [option()]
  def defaults, do: @defaults

  @spec validate([option()]) :: {:ok, [option()]} | {:error, NimbleOptions.ValidationError.t()}
  def validate(options) when options === @defaults, do: {:ok, options}

  def validate(options) do
    if Enum.all?(options, &valid?/1) and unique?(options) do
      {:ok, merge(options)}
    else
      {:error, error} = NimbleOptions.validate(options, @schema)
      {:error, %{error | keys_path: [:sanitize | error.keys_path]}}
    end
  end

  @spec valid?({atom(), option()}) :: boolean()
  defp valid?({key, _value} = option) do
    case @key_schemas do
      %{^key => schema} -> match?({:ok, _validated}, NimbleOptions.validate([option], schema))
      %{} -> false
    end
  end

  @spec unique?([option()]) :: boolean()
  defp unique?(options), do: length(options) == length(Enum.uniq_by(options, &elem(&1, 0)))

  @spec merge([option()]) :: [option()]
  defp merge(options) do
    defaults = defaults_for(Map.keys(options[:allowed_classes] || %{}) ++ Map.keys(options[:add_allowed_classes] || %{}))
    if options === defaults, do: options, else: Keyword.merge(defaults, options)
  end

  @spec defaults_for([String.t()]) :: [option()]
  defp defaults_for([]), do: @defaults

  defp defaults_for(class_tags) do
    tag_attributes =
      Map.new(@defaults[:tag_attributes], fn {tag, attributes} ->
        if tag in class_tags, do: {tag, List.delete(attributes, "class")}, else: {tag, attributes}
      end)

    Keyword.put(@defaults, :tag_attributes, tag_attributes)
  end
end
