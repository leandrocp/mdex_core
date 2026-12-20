defmodule MDEx.Fragment do
  @moduledoc """
  A node, or a non-empty list of nodes, that `c:MDEx.Parser.to_html/2`,
  `c:MDEx.Parser.to_xml/2` and `c:MDEx.Parser.to_markdown/2` render as a
  document that holds them. The guard `is_fragment/1` tells it apart from a document.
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

  defguardp is_md_node(term) when is_struct(term) and is_map_key(@node_modules, :erlang.map_get(:__struct__, term))

  @doc """
  Returns `true` for a node struct, such as `%MDEx.Heading{}`, or for a
  non-empty list whose first element is one, and `false` for anything else,
  including a document, `[]` and a list whose first element is a list.

  A parser uses it to tell a `t:t/0` from a document. Import it, or require
  `MDEx.Fragment`, before you call it:

      import MDEx.Fragment, only: [is_fragment: 1]

      def render(source) when is_fragment(source), do: wrap(source)

  ## Examples

      iex> MDEx.Fragment.is_fragment(%MDEx.Heading{level: 1, nodes: [%MDEx.Text{literal: "Hi"}]})
      true

      iex> MDEx.Fragment.is_fragment([%MDEx.Text{literal: "a"}, %MDEx.Text{literal: "b"}])
      true

      iex> MDEx.Fragment.is_fragment(%{nodes: [], sourcepos: %MDEx.Sourcepos{}})
      false

      iex> MDEx.Fragment.is_fragment([])
      false

      iex> MDEx.Fragment.is_fragment([[%MDEx.Text{literal: "a"}]])
      false
  """
  defguard is_fragment(term) when is_md_node(term) or (is_list(term) and term != [] and is_md_node(hd(term)))
end
