defmodule MDEx.InvalidInputErrorTest do
  use ExUnit.Case, async: true

  alias MDEx.InvalidInputError

  test ":found keeps the first 64 bytes of a large document" do
    document = String.duplicate("# Title\n\nSome text.\n\n", 500) <> <<255>>
    error = InvalidInputError.exception(reason: :invalid_utf8, found: document)

    assert error.found == binary_part(document, 0, 64)
  end

  test "the :invalid_utf8 message shows the first 64 bytes of a large document" do
    document = String.duplicate("# Title\n\nSome text.\n\n", 500) <> <<255>>
    error = InvalidInputError.exception(reason: :invalid_utf8, found: document)

    assert Exception.message(error) == "Markdown is not valid UTF-8, starts with: #{inspect(binary_part(document, 0, 64))}"
  end

  test "a cut inside a multi-byte character drops that character" do
    error = InvalidInputError.exception(reason: :invalid_utf8, found: String.duplicate("a", 63) <> "é" <> <<255>>)

    assert error.found == String.duplicate("a", 63)
    assert String.valid?(error.found)
  end

  test "an invalid first byte keeps the 64 bytes" do
    found = <<255>> <> String.duplicate("é", 40)
    error = InvalidInputError.exception(reason: :invalid_utf8, found: found)

    assert error.found == binary_part(found, 0, 64)
  end

  test "a non-string input stays whole in :found" do
    assert %InvalidInputError{found: nil} = InvalidInputError.exception(reason: :invalid_type, found: nil)

    map = Map.new(1..1000, &{&1, String.duplicate("x", 4096)})
    error = InvalidInputError.exception(reason: :invalid_type, found: map)

    assert error.found == map
  end

  test "the :invalid_type message shows a small input in full" do
    error = InvalidInputError.exception(reason: :invalid_type, found: nil)

    assert Exception.message(error) == "expected either a Markdown string or a MDEx.Document struct, got: nil"
  end

  test "the :invalid_type message shows at most the first 64 bytes of a large input" do
    map = Map.new(1..1000, &{&1, String.duplicate("x", 4096)})
    error = InvalidInputError.exception(reason: :invalid_type, found: map)
    "expected either a Markdown string or a MDEx.Document struct, got: " <> shown = Exception.message(error)

    assert byte_size(shown) <= 64
    assert String.starts_with?(shown, "%{")
  end

  test "each reason has a one-line message" do
    for reason <- [:invalid_utf8, :invalid_type, :invalid_fragment] do
      message = Exception.message(InvalidInputError.exception(reason: reason, found: "a\n\nb" <> String.duplicate("c", 100)))

      refute message =~ "\n", "#{reason}"
    end
  end

  test "the :invalid_fragment message shows the start of the input" do
    assert Exception.message(InvalidInputError.exception(reason: :invalid_fragment, found: "a\n\nb")) ==
             ~s(Markdown does not parse into a single fragment, starts with: "a\\n\\nb")
  end

  test "a struct inside the input stays in :found" do
    error = InvalidInputError.exception(reason: :invalid_type, found: {:ok, ~D[2026-12-17]})

    assert error.found == {:ok, ~D[2026-12-17]}
  end

  test "a struct inside the input shows as a map in the message" do
    error = InvalidInputError.exception(reason: :invalid_type, found: {:ok, ~D[2026-12-17]})

    assert Exception.message(error) =~ "got: {:ok, %{"
    assert Exception.message(error) =~ "__struct__: Date"
  end

  test "the message for a struct inside the input is on one line" do
    error = InvalidInputError.exception(reason: :invalid_type, found: {:ok, ~D[2026-12-17]})

    refute Exception.message(error) =~ "\n"
  end

  test "raise builds the error through exception/1" do
    error = assert_raise InvalidInputError, fn -> raise InvalidInputError, reason: :invalid_type, found: {:a, :b} end

    assert error.found == {:a, :b}
  end
end
