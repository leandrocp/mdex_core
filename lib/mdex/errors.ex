defmodule MDEx.InvalidInputError do
  @moduledoc """
  Given input is invalid.

  `:reason` says why:

    * `:invalid_utf8` - the Markdown is not valid UTF-8.
    * `:invalid_type` - the input is not a Markdown string, a `MDEx.Document`
      struct or a node of one.
    * `:invalid_fragment` - the Markdown does not parse into a single fragment.

  For `:invalid_utf8` and `:invalid_fragment`, `:found` holds at most the
  first 64 bytes of the Markdown, without a character cut in half, so a large
  document doesn't end up in the message or in logs. For `:invalid_type`,
  `:found` is the input itself, such as `nil`, and the message shows at most
  the first 64 bytes of its `inspect/2` text, where structs show as maps.
  """

  @limit 64

  defexception [:reason, :found]

  @type reason() :: :invalid_utf8 | :invalid_type | :invalid_fragment

  @type t() :: %__MODULE__{reason: reason(), found: input()}

  @type input() ::
          binary()
          | bitstring()
          | atom()
          | number()
          | list()
          | tuple()
          | map()
          | pid()
          | port()
          | reference()
          | fun()

  @impl true
  @spec exception(reason: reason(), found: input()) :: t()
  def exception(options) do
    reason = Keyword.fetch!(options, :reason)
    found = Keyword.fetch!(options, :found)

    %__MODULE__{reason: reason, found: limit(reason, found)}
  end

  @spec limit(reason(), input()) :: input()
  defp limit(:invalid_type, found), do: found
  defp limit(_reason, found) when is_binary(found), do: limit(found)
  defp limit(_reason, found), do: inspected(found)

  @spec inspected(input()) :: binary()
  defp inspected(found), do: found |> inspect(limit: 5, printable_limit: @limit, structs: false) |> limit()

  @spec limit(binary()) :: binary()
  defp limit(found) when is_binary(found) and byte_size(found) <= @limit, do: :binary.copy(found)

  defp limit(found) when is_binary(found) do
    prefix = binary_part(found, 0, @limit)

    case :unicode.characters_to_binary(prefix) do
      {:incomplete, complete, _rest} -> :binary.copy(complete)
      _valid_or_error -> :binary.copy(prefix)
    end
  end

  @impl true
  @spec message(t()) :: String.t()
  def message(%__MODULE__{reason: :invalid_utf8, found: found}),
    do: "Markdown is not valid UTF-8, starts with: #{inspect(found)}"

  def message(%__MODULE__{reason: :invalid_type, found: found}),
    do: "expected either a Markdown string or a MDEx.Document struct, got: #{inspected(found)}"

  def message(%__MODULE__{reason: :invalid_fragment, found: found}),
    do: "Markdown does not parse into a single fragment, starts with: #{inspect(found)}"
end

defmodule MDEx.DecodeError do
  @moduledoc """
  Failed to decode a Document.

  Usually this means that a `MDEx.Document` is invalid and cannot be decoded.
  """

  defexception [:document, :error]

  @type t() :: %__MODULE__{
          document: map() | nil,
          error: Exception.t() | {:custom_converter_error, term()} | nil
        }

  @spec message(t()) :: String.t()
  def message(%__MODULE__{document: document, error: error}) when is_nil(error) do
    """
    failed to decode the following Document

    Document:

      #{inspect(document)}

    """
  end

  def message(%__MODULE__{document: document, error: error}) do
    """
    failed to decode the following Document

    Document:

      #{inspect(document)}

    Got:

      #{inspect(error)}

    """
  end
end

# credo:disable-for-next-line Credo.Check.Consistency.ExceptionNames
defmodule MDEx.InvalidSelector do
  @moduledoc """
  Invalid Access key selector.
  """

  defexception [:selector]

  @type t() :: %__MODULE__{selector: atom()}

  @spec message(t()) :: String.t()
  def message(%__MODULE__{selector: selector}) do
    """
    invalid Access key selector

    Got:

      #{inspect(selector)}

    """
  end
end

defmodule MDEx.ParseTimeExceededError do
  @moduledoc """
  Markdown parsing ran past the `budget: [parse_time: milliseconds]` option.

  `:parse_time` is the limit that was exceeded, in milliseconds.
  """

  defexception [:parse_time]

  @type t() :: %__MODULE__{parse_time: pos_integer()}

  @impl true
  @spec message(t()) :: String.t()
  def message(%__MODULE__{parse_time: parse_time}) do
    "Markdown parsing exceeded its #{parse_time} ms time limit"
  end
end

defmodule MDEx.ParseMemoryExceededError do
  @moduledoc """
  Markdown parsing held more memory than the `budget: [parse_memory: bytes]` option allows.

  `:parse_memory` is the limit that was exceeded, in bytes.
  """

  defexception [:parse_memory]

  @type t() :: %__MODULE__{parse_memory: pos_integer()}

  @impl true
  @spec message(t()) :: String.t()
  def message(%__MODULE__{parse_memory: parse_memory}) do
    "Markdown parsing exceeded its #{parse_memory} byte memory limit"
  end
end

defmodule MDEx.SyntaxHighlightError do
  @moduledoc """
  Syntax highlighting failed, or the requested highlighter is not available.
  """

  defexception [:message]

  @type t() :: %__MODULE__{message: String.t()}
end

defmodule MDEx.UnsupportedOptionError do
  @moduledoc """
  The parser does not have an option that was set, such as `syntax_highlight:`.

  `:option` is the option and `:parser` the module of the parser.
  """

  defexception [:option, :parser]

  @type t() :: %__MODULE__{option: atom(), parser: module()}

  @impl true
  @spec message(t()) :: String.t()
  def message(%__MODULE__{option: option, parser: parser}) do
    "#{inspect(parser)} does not support the #{inspect(option)} option yet"
  end
end
