defmodule MDEx.Root do
  @moduledoc """
  The root of a document: a map with `:nodes` and `:sourcepos`.
  `c:MDEx.Parser.parse_document/2` returns one with only these two keys, and
  `c:MDEx.Parser.to_html/2`, `c:MDEx.Parser.to_xml/2` and
  `c:MDEx.Parser.to_markdown/2` read only these two keys, so they accept an
  `MDEx.Document` struct as is.
  """

  @typedoc """
  A value kept by a caller on its own document root, such as the `:options`,
  `:buffer`, `:steps` and `:private` of `MDEx.Document`. A parser ignores it.
  """
  @type field :: module() | boolean() | keyword() | [String.t()] | [{atom(), function()}] | map()

  @type t :: %{
          required(:nodes) => [MDEx.Parser.md_node()],
          required(:sourcepos) => MDEx.Sourcepos.t(),
          optional(atom()) => field()
        }
end
