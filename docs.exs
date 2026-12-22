[
  extras: ["README.md", "CHANGELOG.md"],
  groups_for_modules: [
    Contract: [MDEx.Parser, MDEx.Fragment, MDEx.Root, MDEx.Options],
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
