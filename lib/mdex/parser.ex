defmodule MDEx.Parser do
  @moduledoc """
  The behaviour of a Markdown parser for MDEx: the package that parses,
  renders and sanitizes Markdown.

  An application adds `mdex` and a parser package to its dependencies.
  `config :mdex, parser:` in `config/config.exs` selects the parser:

      config :mdex, parser: MyParser

  Without the key, MDEx uses the first-party parser installed by the
  application, so a third-party parser always needs the key. When the
  application installs two first-party parsers, MDEx uses the default one,
  prints a warning at its first call, and the key selects one. With no parser,
  the first call raises an error.

  Set the key in `config/config.exs` or a file it imports. Function calls and
  `~MD` sigils use it, and Mix compiles the sigils again when it changes. A key
  set only in `config/runtime.exs` changes the parser of function calls, but
  `~MD` sigils compile before Mix reads `config/runtime.exs`, so they use the
  installed first-party parser. An application with `~MD` sets the key in
  `config/config.exs`; when `config/runtime.exs` sets a different value, its
  release stops at start with Elixir's error for a compile-time value. Under
  `mix run`, `mix phx.server` or `mix test`, the same two files give no error:
  `~MD` sigils use the value from `config/config.exs`, and function calls use
  the value from `config/runtime.exs`.

  The `~MD` sigil calls the parser when its module compiles, so a library that
  uses `~MD` lists the first-party parsers as optional dependencies, and a
  third-party parser as an optional dependency too.

  A parser package adds `mdex_core` to its dependencies and defines a module
  with `@behaviour MDEx.Parser` that implements every callback below. It
  builds and reads the `MDEx` node structs, such as `MDEx.Heading`, and returns
  the `MDEx` exceptions in `t:markdown_error/0` and `t:document_error/0`. MDEx returns the
  exception from its non-bang functions and raises it from the bang functions,
  and it fills in the `:document` of a `MDEx.DecodeError`.

  The root of a document is a map with `:nodes` and `:sourcepos`, see
  `t:document/0`. MDEx passes its `MDEx.Document` struct, and the parser reads
  only those two keys.

  The options are an `MDEx.Options` struct. `c:validate_options/1` returns it,
  usually through `MDEx.Options.validate/1`, and a parser can add its own
  checks there.
  """

  @typedoc """
  A node of a document: one of the `MDEx` node structs, or a nested document,
  such as an `MDEx.Document` returned by a `MDEx.traverse_and_update/2`
  callback. A nested document is a map with `__struct__: MDEx.Document`,
  `:nodes` and `:sourcepos`. It stays a container node:
  `c:to_html/2` and `c:to_markdown/2` write no markup for
  the node itself and render its children, and `c:to_xml/2` writes it
  as a nested `<document>` element. Any other map that is not a node struct
  returns `MDEx.DecodeError`.
  """
  @type md_node ::
          document()
          | MDEx.FrontMatter.t()
          | MDEx.BlockQuote.t()
          | MDEx.List.t()
          | MDEx.ListItem.t()
          | MDEx.DescriptionList.t()
          | MDEx.DescriptionItem.t()
          | MDEx.DescriptionTerm.t()
          | MDEx.DescriptionDetails.t()
          | MDEx.CodeBlock.t()
          | MDEx.HtmlBlock.t()
          | MDEx.Paragraph.t()
          | MDEx.Heading.t()
          | MDEx.ThematicBreak.t()
          | MDEx.FootnoteDefinition.t()
          | MDEx.FootnoteReference.t()
          | MDEx.Table.t()
          | MDEx.TableRow.t()
          | MDEx.TableCell.t()
          | MDEx.Text.t()
          | MDEx.TaskItem.t()
          | MDEx.SoftBreak.t()
          | MDEx.LineBreak.t()
          | MDEx.Code.t()
          | MDEx.HtmlInline.t()
          | MDEx.Raw.t()
          | MDEx.Emph.t()
          | MDEx.Strong.t()
          | MDEx.Strikethrough.t()
          | MDEx.Highlight.t()
          | MDEx.Insert.t()
          | MDEx.Superscript.t()
          | MDEx.Link.t()
          | MDEx.Image.t()
          | MDEx.ShortCode.t()
          | MDEx.Math.t()
          | MDEx.MultilineBlockQuote.t()
          | MDEx.Escaped.t()
          | MDEx.WikiLink.t()
          | MDEx.Underline.t()
          | MDEx.Subscript.t()
          | MDEx.SpoileredText.t()
          | MDEx.Subtext.t()
          | MDEx.EscapedTag.t()
          | MDEx.Alert.t()
          | MDEx.Callout.t()
          | MDEx.CalloutTitle.t()
          | MDEx.CommentInline.t()
          | MDEx.MultilineComment.t()
          | MDEx.BlockId.t()
          | MDEx.LinkReferenceDefinition.t()
          | MDEx.GridTable.t()
          | MDEx.GridTableRow.t()
          | MDEx.GridTableCell.t()
          | MDEx.MathBlock.t()
          | MDEx.BlockDirective.t()
          | MDEx.HeexBlock.t()
          | MDEx.HeexInline.t()

  @typedoc """
  A node, or a non-empty list of nodes, that `c:to_html/2`, `c:to_xml/2` and
  `c:to_markdown/2` render as a document that holds them. `fragment?/1` tells
  it apart from a document.
  """
  @type fragment :: md_node() | [md_node(), ...]

  @typedoc """
  A value kept by a caller on its own document root, such as the `:options`,
  `:buffer`, `:steps` and `:private` of `MDEx.Document`. A parser ignores it.
  """
  @type root_field :: module() | boolean() | keyword() | [String.t()] | [{atom(), function()}] | map()

  @typedoc """
  The root of a document. `c:parse_document/2` returns a map with only
  `:nodes` and `:sourcepos`, and the `document_to_*` callbacks read only these
  two keys, so they accept an `MDEx.Document` struct as is.
  """
  @type document :: %{
          required(:nodes) => [md_node()],
          required(:sourcepos) => MDEx.Sourcepos.t(),
          optional(atom()) => root_field()
        }

  @typedoc """
  The options struct, which `c:validate_options/1` returns. MDEx validates
  the options once and passes this struct to the other callbacks.
  """
  @type options :: MDEx.Options.t()

  @typedoc """
  The options passed by MDEx to `c:validate_options/1`. The `extension`, `parse`
  and `render` keyword lists hold the keys of `priv/options.exs`.
  """
  @type options_input :: [
          extension: keyword(),
          parse: keyword(),
          render: keyword(),
          syntax_highlight: [engine: :lumis | :syntect, opts: keyword(), inline_code: boolean()] | nil,
          sanitize: {:custom, map()} | nil,
          budget: [parse_time: non_neg_integer() | nil, parse_memory: non_neg_integer() | nil] | nil
        ]

  @typedoc """
  An error from a callback that takes Markdown: `MDEx.InvalidInputError` for
  Markdown that is not valid UTF-8, with `reason: :invalid_utf8` and the
  first 64 bytes of the Markdown in `:found`, or for a source of the wrong
  type, with `reason: :invalid_type` and the source in `:found`, a parse over
  its `:budget`, a failed syntax highlighter, or an option not
  supported by the parser.
  """
  @type markdown_error ::
          MDEx.InvalidInputError.t()
          | MDEx.ParseTimeExceededError.t()
          | MDEx.ParseMemoryExceededError.t()
          | MDEx.SyntaxHighlightError.t()
          | MDEx.UnsupportedOptionError.t()

  @typedoc """
  An error from a callback that takes a document: `MDEx.DecodeError` for a
  document that the parser cannot decode, `MDEx.InvalidInputError` with
  `reason: :invalid_type` for a source of the wrong type, a failed syntax
  highlighter, or an option not supported by the parser.
  """
  @type document_error ::
          MDEx.DecodeError.t()
          | MDEx.InvalidInputError.t()
          | MDEx.ParseTimeExceededError.t()
          | MDEx.ParseMemoryExceededError.t()
          | MDEx.SyntaxHighlightError.t()
          | MDEx.UnsupportedOptionError.t()

  @typedoc "The options passed by `MDEx.safe_html/2` to `c:safe_html/2`."
  @type safe_html_options :: [
          sanitize: MDEx.Options.sanitize_input(),
          escape: [content: boolean(), curly_braces_in_code: boolean()]
        ]

  @doc """
  Validates the options and returns an `MDEx.Options` struct, or a
  `NimbleOptions.ValidationError` for an unknown key or a wrong value.
  """
  @callback validate_options(options_input()) :: {:ok, options()} | {:error, NimbleOptions.ValidationError.t()}

  @doc """
  Same as `c:validate_options/1` but returns the options struct, and raises the
  `NimbleOptions.ValidationError` that `c:validate_options/1` returns.
  """
  @callback validate_options!(options_input()) :: options()

  @doc """
  Parses Markdown into a `t:document/0` with only `:nodes` and `:sourcepos`.

  It returns `{:error, %NimbleOptions.ValidationError{}}` for invalid options and
  `{:error, %MDEx.InvalidInputError{reason: :invalid_type}}` for a source that is not a string,
  and raises for neither.
  """
  @callback parse_document(markdown :: String.t(), options()) ::
              {:ok, document()} | {:error, NimbleOptions.ValidationError.t() | markdown_error()}

  @doc """
  Same as `c:parse_document/2` but returns the document, and raises the exception
  that `c:parse_document/2` returns.
  """
  @callback parse_document!(markdown :: String.t(), options()) :: document()

  @doc """
  Renders Markdown, a document, a node or a non-empty list of nodes as HTML.
  A node or a list of nodes renders as a document that holds them.

  The result keeps no trailing line ending: when it ends in `>\\n`, that `\\n` is dropped,
  and otherwise every trailing `\\r\\n`, `\\n` and `\\r` is dropped. Trailing spaces stay.

  It returns `{:error, %NimbleOptions.ValidationError{}}` for invalid options and
  `{:error, %MDEx.InvalidInputError{reason: :invalid_type}}` for a source that is none of these,
  such as `[]` or a struct that is neither a node nor `MDEx.Document`,
  and raises for neither.
  """
  @callback to_html(source :: String.t() | document() | fragment(), options()) ::
              {:ok, String.t()} | {:error, NimbleOptions.ValidationError.t() | markdown_error() | document_error()}

  @doc """
  Same as `c:to_html/2` but returns the string, and raises the exception that `c:to_html/2` returns.
  """
  @callback to_html!(source :: String.t() | document() | fragment(), options()) :: String.t()

  @doc """
  Renders Markdown, a document, a node or a non-empty list of nodes as CommonMark XML.
  A node or a list of nodes renders as a document that holds them.

  The result keeps no trailing line ending: when it ends in `>\\n`, that `\\n` is dropped,
  and otherwise every trailing `\\r\\n`, `\\n` and `\\r` is dropped. Trailing spaces stay.

  It returns `{:error, %NimbleOptions.ValidationError{}}` for invalid options and
  `{:error, %MDEx.InvalidInputError{reason: :invalid_type}}` for a source that is none of these,
  such as `[]` or a struct that is neither a node nor `MDEx.Document`,
  and raises for neither.
  """
  @callback to_xml(source :: String.t() | document() | fragment(), options()) ::
              {:ok, String.t()} | {:error, NimbleOptions.ValidationError.t() | markdown_error() | document_error()}

  @doc """
  Same as `c:to_xml/2` but returns the string, and raises the exception that `c:to_xml/2` returns.
  """
  @callback to_xml!(source :: String.t() | document() | fragment(), options()) :: String.t()

  @doc """
  Renders a document, a node or a non-empty list of nodes as CommonMark.
  A node or a list of nodes renders as a document that holds them.

  The result keeps no trailing line ending: when it ends in `>\\n`, that `\\n` is dropped,
  and otherwise every trailing `\\r\\n`, `\\n` and `\\r` is dropped. Trailing spaces stay.

  It returns `{:error, %NimbleOptions.ValidationError{}}` for invalid options and
  `{:error, %MDEx.InvalidInputError{reason: :invalid_type}}` for a source that is none of these,
  such as Markdown, `[]` or a struct that is neither a node nor `MDEx.Document`,
  and raises for neither.
  """
  @callback to_markdown(document() | fragment(), options()) ::
              {:ok, String.t()} | {:error, NimbleOptions.ValidationError.t() | document_error()}

  @doc """
  Same as `c:to_markdown/2` but returns the string, and raises the exception that
  `c:to_markdown/2` returns.
  """
  @callback to_markdown!(document() | fragment(), options()) :: String.t()

  @doc """
  Turns heading text into the anchor returned by `MDEx.anchorize/1`. Returns an
  anchor for every binary, including one that is not valid UTF-8.
  """
  @callback anchorize(text :: String.t()) :: String.t()

  @doc """
  Returns `true` for a URL, such as `javascript:alert(1)`, that MDEx leaves out
  of Delta and Slack output unless `render: [unsafe: true]` is set. Returns a
  boolean for every binary, including one that is not valid UTF-8.
  """
  @callback dangerous_url?(url :: String.t()) :: boolean()

  @doc """
  Sanitizes and escapes HTML for `MDEx.safe_html/2`. `sanitize:` takes what `MDEx.Options.validate_sanitize/1`
  takes: a keyword list or a map of sanitize options, or `:clean`. `sanitize: nil` means `default_sanitize_options/0`
  of `MDEx.Options`, and `sanitize: false` turns the sanitizer off. `escape: [content: true]`
  escapes the whole sanitized string, and `escape: [curly_braces_in_code: true]` escapes `{` and `}` inside `<code>`.
  An unknown option, at the top level or inside `:escape`, or options that are not a keyword list,
  raise `NimbleOptions.ValidationError` with the key and message `MDEx.safe_html/2` raises.
  """
  @callback safe_html(html :: String.t(), safe_html_options()) :: String.t()

  @node_modules Map.from_keys(
                  [
                    MDEx.FrontMatter,
                    MDEx.BlockQuote,
                    MDEx.List,
                    MDEx.ListItem,
                    MDEx.DescriptionList,
                    MDEx.DescriptionItem,
                    MDEx.DescriptionTerm,
                    MDEx.DescriptionDetails,
                    MDEx.CodeBlock,
                    MDEx.HtmlBlock,
                    MDEx.Paragraph,
                    MDEx.Heading,
                    MDEx.ThematicBreak,
                    MDEx.FootnoteDefinition,
                    MDEx.FootnoteReference,
                    MDEx.Table,
                    MDEx.TableRow,
                    MDEx.TableCell,
                    MDEx.Text,
                    MDEx.TaskItem,
                    MDEx.SoftBreak,
                    MDEx.LineBreak,
                    MDEx.Code,
                    MDEx.HtmlInline,
                    MDEx.Raw,
                    MDEx.Emph,
                    MDEx.Strong,
                    MDEx.Strikethrough,
                    MDEx.Highlight,
                    MDEx.Insert,
                    MDEx.Superscript,
                    MDEx.Link,
                    MDEx.Image,
                    MDEx.ShortCode,
                    MDEx.Math,
                    MDEx.MultilineBlockQuote,
                    MDEx.Escaped,
                    MDEx.WikiLink,
                    MDEx.Underline,
                    MDEx.Subscript,
                    MDEx.SpoileredText,
                    MDEx.Subtext,
                    MDEx.EscapedTag,
                    MDEx.Alert,
                    MDEx.Callout,
                    MDEx.CalloutTitle,
                    MDEx.CommentInline,
                    MDEx.MultilineComment,
                    MDEx.BlockId,
                    MDEx.LinkReferenceDefinition,
                    MDEx.GridTable,
                    MDEx.GridTableRow,
                    MDEx.GridTableCell,
                    MDEx.MathBlock,
                    MDEx.BlockDirective,
                    MDEx.HeexBlock,
                    MDEx.HeexInline
                  ],
                  true
                )

  @doc """
  Returns `true` for a node struct, such as `%MDEx.Heading{}`, or for a list
  whose first element is one, and `false` for anything else, including a
  document and `[]`.

  A parser calls it to tell a `t:fragment/0` from a document.

  ## Examples

      iex> MDEx.Parser.fragment?(%MDEx.Heading{level: 1, nodes: [%MDEx.Text{literal: "Hi"}]})
      true

      iex> MDEx.Parser.fragment?([%MDEx.Text{literal: "a"}, %MDEx.Text{literal: "b"}])
      true

      iex> MDEx.Parser.fragment?(%{nodes: [], sourcepos: %MDEx.Sourcepos{}})
      false

      iex> MDEx.Parser.fragment?([])
      false
  """
  @spec fragment?(fragment() | document() | MDEx.InvalidInputError.input()) :: boolean()
  def fragment?([node | _nodes]), do: fragment?(node)
  def fragment?(%module{}) when is_map_key(@node_modules, module), do: true
  def fragment?(_source), do: false
end
