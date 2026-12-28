%{
  extension: [
    strikethrough: [
      type: :boolean,
      default: false,
      doc: "Enables the [strikethrough extension](https://github.github.com/gfm/#strikethrough-extension-) from the GFM spec."
    ],
    tagfilter: [
      type: :boolean,
      default: false,
      doc: "Enables the [tagfilter extension](https://github.github.com/gfm/#disallowed-raw-html-extension-) from the GFM spec."
    ],
    table: [
      type: :boolean,
      default: false,
      doc: "Enables the [table extension](https://github.github.com/gfm/#tables-extension-) from the GFM spec."
    ],
    grid_table: [
      type: :boolean,
      default: false,
      doc:
        "Enables [Pandoc-style grid tables](https://comrak.ee/extensions/grid-table.html), whose cells hold blocks and can span columns and rows. See `MDEx.GridTable`."
    ],
    autolink: [
      type: :boolean,
      default: false,
      doc: "Enables the [autolink extension](https://github.github.com/gfm/#autolinks-extension-) from the GFM spec."
    ],
    tasklist: [
      type: :boolean,
      default: false,
      doc: "Enables the [task list extension](https://github.github.com/gfm/#task-list-items-extension-) from the GFM spec."
    ],
    superscript: [
      type: :boolean,
      default: false,
      doc: "Enables superscript text using single carets: `^a^`."
    ],
    header_id_prefix: [
      type: :string,
      default: nil,
      doc: "Enables the header IDs extension, with the given ID prefix."
    ],
    header_id_prefix_in_href: [
      type: :boolean,
      default: false,
      doc: "When enabled alongside `header_id_prefix`, the prefix is also applied to the `href` anchor in the generated link."
    ],
    footnotes: [
      type: :boolean,
      default: false,
      doc: "Enables the footnotes extension per cmark-gfm."
    ],
    inline_footnotes: [
      type: :boolean,
      default: false,
      doc: "With `:footnotes`, enables inline footnotes with `^[footnote content]` syntax."
    ],
    description_lists: [
      type: :boolean,
      default: false,
      doc: "Enables the description lists extension."
    ],
    front_matter_delimiter: [
      type: :string,
      default: nil,
      doc: "Enables the front matter extension, with the given delimiter, such as `\"---\"`."
    ],
    multiline_block_quotes: [
      type: :boolean,
      default: false,
      doc: "Enables the multiline block quotes extension: lines between `>>>` fences."
    ],
    alerts: [
      type: :boolean,
      default: false,
      doc: "Enables GitHub style alerts."
    ],
    ofm_callouts: [
      type: :boolean,
      default: false,
      doc:
        "Enables Obsidian callouts with arbitrary types, metadata, Markdown titles, and fold markers. Takes precedence over alerts; folding behavior requires application CSS/JavaScript."
    ],
    ofm_comments: [
      type: :boolean,
      default: false,
      doc: "Enables Obsidian `%%` comments. As in Obsidian, the HTML leaves them out; the document and the XML keep them."
    ],
    ofm_block_ids: [
      type: :boolean,
      default: false,
      doc:
        "Enables [Obsidian block identifiers](https://comrak.ee/extensions/ofm-block-ids.html): a trailing `^name` becomes a `MDEx.BlockId`, and HTML renders it as `id=\"^name\"` on the block it ends."
    ],
    math_dollars: [
      type: :boolean,
      default: false,
      doc: "Enables math using dollar syntax."
    ],
    math_dollars_block: [
      type: :boolean,
      default: false,
      doc:
        "With `:math_dollars`, parses lines between `$$` fences as a [display math block](https://comrak.ee/extensions/math.html), `MDEx.MathBlock`, instead of a paragraph of inline math."
    ],
    math_latex: [
      type: :boolean,
      default: false,
      doc: "Enables math using LaTeX-style `\\(...\\)` and `\\[...\\]` delimiters."
    ],
    math_latex_block: [
      type: :boolean,
      default: false,
      doc:
        "With `:math_latex`, parses `\\[` and `\\]` on their own lines as a display math block, `MDEx.MathBlock`."
    ],
    math_code: [
      type: :boolean,
      default: false,
      doc: "Enables the [math code extension](https://github.github.com/gfm/#math-code) from the GFM spec."
    ],
    shortcodes: [
      type: :boolean,
      default: false,
      doc: "Phrases wrapped inside of `:` blocks, such as `:rocket:`, are replaced with emojis."
    ],
    wikilinks_title_after_pipe: [
      type: :boolean,
      default: false,
      doc: "Enables wikilinks using title after pipe syntax: `[[url|title]]`."
    ],
    wikilinks_title_before_pipe: [
      type: :boolean,
      default: false,
      doc: "Enables wikilinks using title before pipe syntax: `[[title|url]]`."
    ],
    wikilinks_ignore_embeds: [
      type: :boolean,
      default: false,
      doc: "Leaves `![[url]]` embeds as literal text while still parsing ordinary wikilinks. Requires one of the wikilink title options."
    ],
    underline: [
      type: :boolean,
      default: false,
      doc: "Enables underlines using double underscores."
    ],
    subscript: [
      type: :boolean,
      default: false,
      doc: "Enables subscript text using single tildes."
    ],
    spoiler: [
      type: :boolean,
      default: false,
      doc: "Enables spoilers using double vertical bars."
    ],
    greentext: [
      type: :boolean,
      default: false,
      doc: "Requires at least one space after a `>` character to generate a blockquote, and restarts blockquote nesting across unique lines of input."
    ],
    subtext: [
      type: :boolean,
      default: false,
      doc: "Enables Discord-style subtext: a line that starts with `-# `."
    ],
    highlight: [
      type: :boolean,
      default: false,
      doc: "Enables the highlight extension using double equals `==highlighted text==`, which renders a `<mark>`."
    ],
    insert: [
      type: :boolean,
      default: false,
      doc: "Enables the insert extension using double plus `++inserted text++`, which renders an `<ins>`."
    ],
    image_url_rewriter: [
      type: :string,
      default: nil,
      doc: """
      Rewrites image URLs with a string template, in which every `{@url}` is replaced by the URL.

      Given the image `![alt text](http://unsafe.com/image.png)` and `image_url_rewriter: "https://example.com?url={@url}"`,
      renders `<p><img src="https://example.com?url=http://unsafe.com/image.png" alt="alt text" /></p>`.
      """
    ],
    link_url_rewriter: [
      type: :string,
      default: nil,
      doc: """
      Rewrites link URLs with a string template, in which every `{@url}` is replaced by the URL.

      Given the link `[my link](http://unsafe.example.com/bad)` and `link_url_rewriter: "https://safe.example.com/norefer?url={@url}"`,
      renders `<p><a href="https://safe.example.com/norefer?url=http://unsafe.example.com/bad">my link</a></p>`.
      """
    ],
    cjk_friendly_emphasis: [
      type: :boolean,
      default: false,
      doc: "Recognizes many emphasis that appear in CJK contexts but are not recognized by plain CommonMark."
    ],
    header_attributes: [
      type: :boolean,
      default: false,
      doc: "Enables attributes on headings: `# Title {#id .class key=value}`."
    ],
    fenced_code_attributes: [
      type: :boolean,
      default: false,
      doc: "Enables attributes on fenced code blocks."
    ],
    inline_code_attributes: [
      type: :boolean,
      default: false,
      doc: "Enables attributes on inline code spans."
    ],
    link_attributes: [
      type: :boolean,
      default: false,
      doc: "Enables attributes on links and images."
    ],
    phoenix_heex: [
      type: :boolean,
      default: false,
      doc: "Enables Phoenix HEEx components and expressions."
    ],
    block_directive: [
      type: :boolean,
      default: false,
      doc: "Enables the container block directive extension. Uses `:::info` syntax to create `<div class=\"info\">` blocks."
    ]
  ],
  parse: [
    smart: [
      type: :boolean,
      default: false,
      doc: "Punctuation (quotes, full-stops and hyphens) are converted into 'smart' punctuation."
    ],
    default_info_string: [
      type: :string,
      default: nil,
      doc: "The default info string for fenced code blocks."
    ],
    relaxed_tasklist_matching: [
      type: :boolean,
      default: false,
      doc: "Accepts any symbol in a task list item's brackets, not only a space, `x` or `X`."
    ],
    relaxed_autolinks: [
      type: :boolean,
      default: false,
      doc:
        "Relax parsing of autolinks, allow links to be detected inside brackets and allow all url schemes. It is intended to allow a very specific type of autolink detection, such as `[this http://and.com that]` or `{http://foo.com}`, on a best can basis."
    ],
    ignore_setext: [
      type: :boolean,
      default: false,
      doc: "Ignore setext headings in input."
    ],
    tasklist_in_table: [
      type: :boolean,
      default: false,
      doc: "Parse a tasklist item if it's the only content of a table cell."
    ],
    leave_footnote_definitions: [
      type: :boolean,
      default: false,
      doc: "Leave footnote definitions inline instead of moving them to the end of the document."
    ],
    leave_link_reference_definitions: [
      type: :boolean,
      default: false,
      doc:
        "Keep link reference definitions in the document as `MDEx.LinkReferenceDefinition` nodes instead of removing them while parsing. Links that use them still hold their own url and title."
    ],
    escaped_char_spans: [
      type: :boolean,
      default: false,
      doc: "Keep escaped characters as `MDEx.Escaped` nodes, so the renderers can tell them apart."
    ],
    ignore_empty_links: [
      type: :boolean,
      default: false,
      doc: "Ignore empty links in input."
    ],
    sourcepos_chars: [
      type: :boolean,
      default: false,
      doc:
        "Convert byte-based columns in source positions to character-based columns, so that multi-byte UTF-8 characters occupy one column instead of multiple."
    ]
  ],
  render: [
    hardbreaks: [
      type: :boolean,
      default: false,
      doc: "[Soft line breaks](http://spec.commonmark.org/0.27/#soft-line-breaks) in the input translate into hard line breaks in the output."
    ],
    github_pre_lang: [
      type: :boolean,
      default: false,
      doc: "GitHub-style `<pre lang=\"xyz\">` is used for fenced code blocks with info tags."
    ],
    full_info_string: [
      type: :boolean,
      default: false,
      doc: "Enable full info strings for code blocks."
    ],
    width: [
      type: {:integer, 0..18_446_744_073_709_551_615},
      default: 0,
      doc: "The wrap column when outputting CommonMark."
    ],
    unsafe: [
      type: :boolean,
      default: false,
      doc: "Allow rendering of raw HTML and potentially dangerous links."
    ],
    escape: [
      type: :boolean,
      default: false,
      doc: "Escape raw HTML instead of clobbering it."
    ],
    list_style: [
      type: {:enum, [:dash, :plus, :star]},
      default: :dash,
      doc: "The [bullet list marker](https://spec.commonmark.org/0.30/#bullet-list-marker) to use when outputting CommonMark."
    ],
    sourcepos: [
      type: :boolean,
      default: false,
      doc: "Include source position attributes in HTML and XML output."
    ],
    attributes: [
      type: :boolean,
      default: false,
      doc: """
      With `:unsafe`, render the attributes parsed by `:header_attributes`, `:fenced_code_attributes`,
      `:inline_code_attributes`, and `:link_attributes` on headings, code blocks (on the `<pre>`), code spans,
      links, and images. Without it, `:unsafe` renders them on links and images only.
      Attributes can run script like raw HTML can, so sanitize the output of untrusted input.
      """
    ],
    escaped_char_spans: [
      type: :boolean,
      default: false,
      doc: "Wrap escaped characters in a `<span data-escaped-char>` to allow any post-processing to recognize them."
    ],
    ignore_empty_links: [
      type: :boolean,
      default: false,
      doc: "Ignore empty links in input. Deprecated: use `parse: [ignore_empty_links: true]` instead."
    ],
    gfm_quirks: [
      type: :boolean,
      default: false,
      doc: "Enables GFM quirks in HTML output which break CommonMark compatibility."
    ],
    prefer_fenced: [
      type: :boolean,
      default: false,
      doc: "Prefer fenced code blocks when outputting CommonMark."
    ],
    figure_with_caption: [
      type: :boolean,
      default: false,
      doc: "Render the image as a figure element with the title as its caption."
    ],
    tasklist_classes: [
      type: :boolean,
      default: false,
      doc: "Add classes to the output of the tasklist extension. This allows tasklists to be styled."
    ],
    ol_width: [
      type: {:integer, 0..18_446_744_073_709_551_615},
      default: 0,
      doc: "The minimum marker width of an ordered list when outputting CommonMark. A width lower than 3 does nothing."
    ],
    experimental_minimize_commonmark: [
      type: :boolean,
      default: false,
      doc: """
      Minimise escapes used in CommonMark output by removing each individually and seeing if the resulting document roundtrips.
      Brute-force and expensive, but produces nicer output. The result may not in fact be minimal.
      """
    ],
    compact_html: [
      type: :boolean,
      default: false,
      doc: "Suppress newlines in pretty-printing."
    ],
    alert_style: [
      type: {:enum, [:specific, :semantic]},
      default: :specific,
      doc: "Controls whether alerts render using specific or semantic HTML elements."
    ],
    grid_table_widths: [
      type: :boolean,
      default: false,
      doc: "Render a `<colgroup>` in grid tables with each column's share of the total width."
    ],
    grid_table_width_unit: [
      type: {:enum, [:percent, :ch]},
      default: :percent,
      doc: """
      The unit of the widths written by `grid_table_widths`: `:percent` writes each column's share of the total width,
      and `:ch` writes each column's width in the source, in `ch`.
      """
    ]
  ],
  budget: [
    parse_time: [type: {:integer, 0..18_446_744_073_709_551_615}, default: nil, doc: "Milliseconds the parse may take. `0` or `nil` means no limit."],
    parse_memory: [
      type: {:integer, 0..18_446_744_073_709_551_615},
      default: nil,
      doc: "Bytes of heap the parse may hold. `0` or `nil` means no limit."
    ]
  ],
  sanitize: [
    tags: [
      type: {:list, :string},
      default: [
        "a",
        "abbr",
        "acronym",
        "area",
        "article",
        "aside",
        "b",
        "bdi",
        "bdo",
        "blockquote",
        "br",
        "caption",
        "center",
        "cite",
        "code",
        "col",
        "colgroup",
        "data",
        "dd",
        "del",
        "details",
        "dfn",
        "div",
        "dl",
        "dt",
        "em",
        "figcaption",
        "figure",
        "footer",
        "h1",
        "h2",
        "h3",
        "h4",
        "h5",
        "h6",
        "header",
        "hgroup",
        "hr",
        "i",
        "img",
        "ins",
        "kbd",
        "li",
        "map",
        "mark",
        "nav",
        "ol",
        "p",
        "pre",
        "q",
        "rp",
        "rt",
        "rtc",
        "ruby",
        "s",
        "samp",
        "small",
        "span",
        "strike",
        "strong",
        "sub",
        "summary",
        "sup",
        "table",
        "tbody",
        "td",
        "th",
        "thead",
        "time",
        "tr",
        "tt",
        "u",
        "ul",
        "var",
        "wbr"
      ],
      doc: "Sets the tags that are allowed."
    ],
    add_tags: [type: {:list, :string}, default: [], doc: "Add additional whitelisted tags without overwriting old ones."],
    rm_tags: [type: {:list, :string}, default: [], doc: "Remove already-whitelisted tags."],
    clean_content_tags: [
      type: {:list, :string},
      default: ["script", "style"],
      doc: "Sets the tags whose contents will be completely removed from the output."
    ],
    add_clean_content_tags: [type: {:list, :string}, default: [], doc: "Add additional blacklisted clean-content tags without overwriting old ones."],
    rm_clean_content_tags: [type: {:list, :string}, default: [], doc: "Remove already-blacklisted clean-content tags."],
    tag_attributes: [
      type: {:map, :string, {:list, :string}},
      default: %{
        "a" => ["href", "hreflang"],
        "bdo" => ["dir"],
        "blockquote" => ["cite"],
        "code" => ["class", "style", "translate", "tabindex"],
        "col" => ["align", "char", "charoff", "span"],
        "colgroup" => ["align", "char", "charoff", "span"],
        "del" => ["cite", "datetime"],
        "div" => ["class", "style", "data-line"],
        "hr" => ["align", "size", "width"],
        "img" => ["align", "alt", "height", "src", "width"],
        "ins" => ["cite", "datetime"],
        "ol" => ["start"],
        "pre" => ["class", "style"],
        "q" => ["cite"],
        "span" => ["class", "style", "data-line"],
        "table" => ["align", "char", "charoff", "summary"],
        "tbody" => ["align", "char", "charoff"],
        "td" => ["align", "char", "charoff", "colspan", "headers", "rowspan"],
        "tfoot" => ["align", "char", "charoff"],
        "th" => ["align", "char", "charoff", "colspan", "headers", "rowspan", "scope"],
        "thead" => ["align", "char", "charoff"],
        "tr" => ["align", "char", "charoff"]
      },
      doc: "Sets the HTML attributes that are allowed on specific tags."
    ],
    add_tag_attributes: [
      type: {:map, :string, {:list, :string}},
      default: %{},
      doc: "Add additional whitelisted tag-specific attributes without overwriting old ones."
    ],
    rm_tag_attributes: [type: {:map, :string, {:list, :string}}, default: %{}, doc: "Remove already-whitelisted tag-specific attributes."],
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
      doc:
        "Sets the values of HTML attributes that are to be set on specific tags. With two or more attributes on one tag, their order in the output is not fixed."
    ],
    set_tag_attribute_value: [
      type: {:map, :string, {:map, :string, :string}},
      default: %{},
      doc: "Add an attribute value to set on a specific element."
    ],
    rm_set_tag_attribute_value: [type: {:map, :string, :string}, default: %{}, doc: "Remove existing tag-specific attribute values to be set."],
    generic_attribute_prefixes: [type: {:list, :string}, default: [], doc: "Sets the prefix of attributes that are allowed on any tag."],
    add_generic_attribute_prefixes: [
      type: {:list, :string},
      default: [],
      doc: "Add additional whitelisted attribute prefix without overwriting old ones."
    ],
    rm_generic_attribute_prefixes: [type: {:list, :string}, default: [], doc: "Remove already-whitelisted attribute prefixes."],
    generic_attributes: [type: {:list, :string}, default: ["lang", "title"], doc: "Sets the attributes that are allowed on any tag."],
    add_generic_attributes: [type: {:list, :string}, default: [], doc: "Add additional whitelisted attributes without overwriting old ones."],
    rm_generic_attributes: [type: {:list, :string}, default: [], doc: "Remove already-whitelisted attributes."],
    url_schemes: [
      type: {:list, :string},
      default: [
        "bitcoin",
        "ftp",
        "ftps",
        "geo",
        "http",
        "https",
        "im",
        "irc",
        "ircs",
        "magnet",
        "mailto",
        "mms",
        "mx",
        "news",
        "nntp",
        "openpgp4fpr",
        "sip",
        "sms",
        "smsto",
        "ssh",
        "tel",
        "url",
        "webcal",
        "wtai",
        "xmpp"
      ],
      doc: "Sets the URL schemes permitted on href and src attributes."
    ],
    add_url_schemes: [type: {:list, :string}, default: [], doc: "Add additional whitelisted URL schemes without overwriting old ones."],
    rm_url_schemes: [type: {:list, :string}, default: [], doc: "Remove already-whitelisted attributes."],
    url_relative: [
      type:
        {:or,
         [
           {:enum, [:deny, :passthrough]},
           {:tuple, [{:enum, [:rewrite_with_base]}, :string]},
           {:tuple, [{:enum, [:rewrite_with_root]}, {:tuple, [:string, :string]}]}
         ]},
      default: :passthrough,
      doc: "Configures the behavior for relative URLs: pass-through, resolve-with-base, or deny."
    ],
    link_rel: [
      type: :string,
      nil: true,
      default: "noopener noreferrer",
      doc: "Configures a `rel` attribute that will be added on links. Must be `nil` when `rel` is an allowed attribute."
    ],
    allowed_classes: [type: {:map, :string, {:list, :string}}, default: %{}, doc: "Sets the CSS classes that are allowed on specific tags."],
    add_allowed_classes: [
      type: {:map, :string, {:list, :string}},
      default: %{},
      doc: "Add additional whitelisted classes without overwriting old ones."
    ],
    rm_allowed_classes: [type: {:map, :string, {:list, :string}}, default: %{}, doc: "Remove already-whitelisted attributes."],
    strip_comments: [type: :boolean, default: true, doc: "Configures the handling of HTML comments."],
    filter_style_properties: [
      type: {:list, :string},
      nil: true,
      default: [
        "-webkit-user-select",
        "user-select",
        "color",
        "background-color",
        "display",
        "float",
        "clear",
        "overflow",
        "overflow-x",
        "overflow-y",
        "overflow-wrap",
        "vertical-align",
        "width",
        "min-width",
        "max-width",
        "height",
        "min-height",
        "max-height",
        "padding",
        "padding-top",
        "padding-right",
        "padding-bottom",
        "padding-left",
        "border",
        "border-top",
        "border-right",
        "border-bottom",
        "border-left",
        "border-color",
        "border-style",
        "border-width",
        "border-top-color",
        "border-right-color",
        "border-bottom-color",
        "border-left-color",
        "border-top-style",
        "border-right-style",
        "border-bottom-style",
        "border-left-style",
        "border-top-width",
        "border-right-width",
        "border-bottom-width",
        "border-left-width",
        "border-radius",
        "border-collapse",
        "border-spacing",
        "font",
        "font-family",
        "font-size",
        "font-style",
        "font-variant",
        "font-weight",
        "letter-spacing",
        "line-height",
        "text-align",
        "text-transform",
        "white-space",
        "word-break",
        "word-spacing",
        "text-overflow",
        "direction",
        "unicode-bidi",
        "tab-size",
        "hyphens",
        "text-decoration",
        "text-decoration-color",
        "text-decoration-line",
        "text-decoration-style",
        "text-decoration-thickness",
        "align-content",
        "align-items",
        "align-self",
        "justify-content",
        "justify-items",
        "justify-self",
        "flex",
        "flex-basis",
        "flex-direction",
        "flex-flow",
        "flex-grow",
        "flex-shrink",
        "flex-wrap",
        "order",
        "gap",
        "row-gap",
        "column-gap",
        "table-layout",
        "caption-side",
        "empty-cells",
        "list-style-type"
      ],
      doc: """
      Sets the CSS property names allowed in `style` attributes. For security, the
      default list leaves out properties such as `position` and `background-image`.
      Add or remove properties from `MDEx.Options.default_sanitize_options()[:filter_style_properties]`,
      or set to `nil` to allow every CSS property. The Lumis `:html_multi_themes`
      theme variables, such as `--lumis-dark`, are always kept. When `style` is an allowed tag, the filter is off and a
      `style` attribute keeps every property.
      """
    ],
    id_prefix: [
      type: :string,
      default: nil,
      doc: "Prefixes all `id` attribute values with a given string. Note that the tag and attribute themselves must still be whitelisted."
    ]
  ],
  cases: [
    {[], :ok},
    {%{}, :ok},
    {[extension: [table: true], parse: [smart: true], render: [unsafe: true]], :ok},
    {%{extension: %{table: true}, render: %{list_style: :star}}, :ok},
    {[extension: nil, parse: nil, render: nil, budget: nil], :ok},
    {[extension: [header_id_prefix: nil, front_matter_delimiter: "---"]], :ok},
    {[parse: [ignore_empty_links: true], render: [ignore_empty_links: true]], :ok},
    {[render: [width: 0, ol_width: 18_446_744_073_709_551_615]], :ok},
    {[budget: [parse_time: 100, parse_memory: nil]], :ok},
    {[syntax_highlight: nil], :ok},
    {[syntax_highlight: [engine: :makeup]], :ok},
    {[syntax_highlight: [engine: :nope]], {:error, [], :syntax_highlight}},
    {[sanitize: nil], :ok},
    {[sanitize: false], :ok},
    {[extension: [nope: true]], {:error, [:extension], [:nope]}},
    {[nope: 1], {:error, [], [:nope]}},
    {[extension: "x"], {:error, [], :extension}},
    {%{"extension" => %{}}, {:error, [], nil}},
    {nil, {:error, [], nil}},
    {:x, {:error, [], nil}},
    {[extension: [{:table, true} | :x]], {:error, [], :extension}},
    {[extension: [{:table, true} | nil]], {:error, [], :extension}},
    {[{:extension, []} | %{parse: []}], {:error, [], nil}},
    {[sanitize: {:custom, %{"a" => 1}}], {:error, [], :sanitize}},
    {[sanitize: :clean], :ok},
    {[sanitize: {:custom, %{}}], {:error, [], :sanitize}},
    {[sanitize: []], :ok},
    {[sanitize: %{add_tags: ["video"]}], :ok},
    {[sanitize: [link_rel: nil, filter_style_properties: nil]], :ok},
    {[sanitize: [url_relative: {:rewrite_with_base, "https://example.com"}]], :ok},
    {[sanitize: true], {:error, [], :sanitize}},
    {[sanitize: "clean"], {:error, [], :sanitize}},
    {[sanitize: [nope: 1]], {:error, [:sanitize], [:nope]}},
    {[sanitize: [add_tags: "video"]], {:error, [:sanitize], :add_tags}},
    {[sanitize: [add_tags: [<<255>>]]], {:error, [:sanitize], :add_tags}},
    {[sanitize: [url_relative: {:nope, "x"}]], {:error, [:sanitize], :url_relative}},
    {[sanitize: [add_tags: ["script"]]], {:error, [], :sanitize}},
    {[sanitize: [add_tags: ["script"], rm_clean_content_tags: ["script"]]], :ok},
    {[extension: [table: nil]], {:error, [:extension], :table}},
    {[extension: [table: 1]], {:error, [:extension], :table}},
    {[extension: [table: true], extension: [table: 1]], {:error, [:extension], :table}},
    {[extension: [table: 1], extension: [table: true]], :ok},
    {[extension: [table: 1, table: true]], :ok},
    {[extension: [image_url_rewriter: <<255>>]], {:error, [:extension], :image_url_rewriter}},
    {[extension: [header_id_prefix: :x]], {:error, [:extension], :header_id_prefix}},
    {[parse: [default_info_string: 1]], {:error, [:parse], :default_info_string}},
    {[render: [width: -1]], {:error, [:render], :width}},
    {[render: [width: nil]], {:error, [:render], :width}},
    {[render: [ol_width: 18_446_744_073_709_551_616]], {:error, [:render], :ol_width}},
    {[render: [list_style: :x]], {:error, [:render], :list_style}},
    {[render: [alert_style: nil]], {:error, [:render], :alert_style}},
    {[budget: 1000], {:error, [], :budget}},
    {[budget: [parse_time: -1]], {:error, [:budget], :parse_time}}
  ]
}
