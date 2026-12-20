defmodule MDEx.Fragment do
  @moduledoc """
  A node, or a non-empty list of nodes, that `c:MDEx.Parser.to_html/2`,
  `c:MDEx.Parser.to_xml/2` and `c:MDEx.Parser.to_markdown/2` render as a
  document that holds them. `fragment?/1` tells it apart from a document.
  """

  @type t :: MDEx.Parser.md_node() | [MDEx.Parser.md_node(), ...]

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

  A parser calls it to tell a `t:t/0` from a document.

  ## Examples

      iex> MDEx.Fragment.fragment?(%MDEx.Heading{level: 1, nodes: [%MDEx.Text{literal: "Hi"}]})
      true

      iex> MDEx.Fragment.fragment?([%MDEx.Text{literal: "a"}, %MDEx.Text{literal: "b"}])
      true

      iex> MDEx.Fragment.fragment?(%{nodes: [], sourcepos: %MDEx.Sourcepos{}})
      false

      iex> MDEx.Fragment.fragment?([])
      false
  """
  @spec fragment?(t() | MDEx.Parser.document() | MDEx.InvalidInputError.input()) :: boolean()
  def fragment?([node | _nodes]), do: fragment?(node)
  def fragment?(%module{}) when is_map_key(@node_modules, module), do: true
  def fragment?(_source), do: false
end
