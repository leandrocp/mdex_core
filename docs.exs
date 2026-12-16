[
  extras: ["README.md"],
  groups_for_modules: [
    Contract: [MDEx.Parser],
    Exceptions: [
      MDEx.InvalidInputError,
      MDEx.DecodeError,
      MDEx.InvalidSelector,
      MDEx.ParseTimeExceededError,
      MDEx.ParseMemoryExceededError,
      MDEx.SyntaxHighlightError,
      MDEx.UnsupportedOptionError
    ],
    Nodes: ~r/^MDEx\./
  ]
]
