defmodule MDEx.ParserTest do
  use ExUnit.Case, async: true

  import ExUnit.CaptureIO

  doctest MDEx.Parser

  @non_bang [
    validate_options: 1,
    parse_document: 2,
    to_html: 2,
    to_xml: 2,
    to_markdown: 2,
    anchorize: 1,
    dangerous_url?: 1,
    safe_html: 2
  ]
  @bang [validate_options!: 1, parse_document!: 2, to_html!: 2, to_xml!: 2, to_markdown!: 2]

  test "the behaviour declares every callback, the five bang callbacks included" do
    assert Enum.sort(MDEx.Parser.behaviour_info(:callbacks)) == Enum.sort(@non_bang ++ @bang)
  end

  test "no callback is optional" do
    assert MDEx.Parser.behaviour_info(:optional_callbacks) == []
  end

  test "a parser without the bang callbacks gets a warning naming each of them" do
    functions =
      Enum.map_join(@non_bang, "\n", fn {name, arity} ->
        args = Enum.map_join(1..arity, ", ", &"_arg#{&1}")
        "@impl true\ndef #{name}(#{args}), do: nil"
      end)

    warnings =
      capture_io(:stderr, fn ->
        Code.compile_string("defmodule MDEx.ParserTest.NoBang do\n@behaviour MDEx.Parser\n#{functions}\nend")
      end)

    for {name, arity} <- @bang do
      assert warnings =~ "required by behaviour MDEx.Parser" and warnings =~ "#{name}/#{arity}"
    end
  end
end
