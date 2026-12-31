[
  {"```elixir\nfn main() {\n    let v: Vec<String> = vec![];\n}\n```", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">main</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{</span></span>\n<span class=\"l-line\" data-line=\"2\">    <span style=\"color: #61afef;\">let</span> <span style=\"color: #e06c75;\">v: </span><span style=\"color: #e5c07b;\">Vec</span><span style=\"color: #56b6c2;\">&lt;</span><span style=\"color: #e5c07b;\">String</span><span style=\"color: #56b6c2;\">&gt;</span> <span style=\"color: #56b6c2;\">=</span> <span style=\"color: #e06c75;\">vec!</span><span style=\"color: #c678dd;\">[]</span><span style=\"color: #abb2bf;\">;</span></span>\n<span class=\"l-line\" data-line=\"3\"><span style=\"color: #c678dd;\">}</span></span></code></pre>"},
  {"```elixir\ndef f(x), do: \"<\#{x}>\" # it's & \"q\"\n```", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">def</span> <span style=\"color: #61afef;\">f</span><span style=\"color: #c678dd;\">(</span><span style=\"color: #e06c75;\">x</span><span style=\"color: #c678dd;\">)</span><span style=\"color: #abb2bf;\">,</span> <span style=\"color: #e06c75;\">do: </span><span style=\"color: #98c379;\">&quot;&lt;<span style=\"color: #61afef;\">\#{</span><span style=\"color: #e06c75;\">x</span><span style=\"color: #61afef;\">}</span>&gt;&quot;</span> <span style=\"color: #7f848e;\"># it&#39;s &amp; &quot;q&quot;</span></span></code></pre>"},
  {"```html\n<div class=\"a\"><script>let x = 1;</script></div>\n```", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-html\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\">&lt;div class=&quot;a&quot;&gt;&lt;script&gt;let x = 1;&lt;/script&gt;&lt;/div&gt;</span></code></pre>"},
  {"```javascript\nconst f = (a) => `x${a}`;\n```", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-javascript\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\">const f = (a) =&gt; `x${a}`;</span></code></pre>"},
  {"```json\n{\"a\": [1, 2, {\"b\": null}]}\n```", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-json\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\">{&quot;a&quot;: [1, 2, {&quot;b&quot;: null}]}</span></code></pre>"},
  {"```\n#!/usr/bin/env bash\necho\n```", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-plaintext\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\">#!/usr/bin/env bash</span>\n<span class=\"l-line\" data-line=\"2\">echo</span></code></pre>"},
  {"    fn a() {}", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-plaintext\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\">fn a() {}</span></code></pre>"},
  {"```nope\n<a href=\"b\">'c' & d</a>\n```", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-plaintext\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\">&lt;a href=&quot;b&quot;&gt;&#39;c&#39; &amp; d&lt;/a&gt;</span></code></pre>"},
  {"```python\nx = 1\n```", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-python\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\">x = 1</span></code></pre>"},
  {"```ELIXIR\n:ok\n```\n\n```lib/a.ex\n:ok\n```\n\n```ex\n:ok\n```", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #e06c75;\">:ok</span></span></code></pre>\n<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #e06c75;\">:ok</span></span></code></pre>\n<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #e06c75;\">:ok</span></span></code></pre>"},
  {"```elixir\n```", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top;\" data-line=\"1\"></span></code></pre>"},
  {"```elixir\nfn a() {}\n\n\n```", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span>\n<span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top;\" data-line=\"2\"></span></code></pre>"},
  {"- a\n\n  ```elixir\n  fn a() {}\n  ```\n\n> ```json\n> [1]\n> ```", [syntax_highlight: [engine: :lumis]],
   "<ul>\n<li>\n<p>a</p>\n<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>\n</li>\n</ul>\n<blockquote>\n<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-json\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\">[1]</span></code></pre>\n</blockquote>"},
  {"```elixir theme=github_light highlight_lines=1 pre_class=x\nfn a() {}\nfn b() {}\n```",
   [render: [full_info_string: true], syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis x\" style=\"color: #1f2328; background-color: #ffffff;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #e7eaf0;\" data-line=\"1\"><span style=\"color: #cf222e;\">fn</span> <span style=\"color: #1f2328;\">a</span><span style=\"color: #1f2328;\">()</span> <span style=\"color: #1f2328;\">{}</span></span>\n<span class=\"l-line\" data-line=\"2\"><span style=\"color: #cf222e;\">fn</span> <span style=\"color: #6639ba;\">b</span><span style=\"color: #1f2328;\">()</span> <span style=\"color: #1f2328;\">{}</span></span></code></pre>"},
  {"```elixir theme=github_light highlight_lines=1 pre_class=x\nfn a() {}\n```", [syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir highlight_lines=\"1, oops, 3\"\none\ntwo\nthree\n```", [render: [full_info_string: true], syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #3b4252;\" data-line=\"1\"><span style=\"color: #e06c75;\">one</span></span>\n<span class=\"l-line\" data-line=\"2\"><span style=\"color: #e06c75;\">two</span></span>\n<span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #3b4252;\" data-line=\"3\"><span style=\"color: #e06c75;\">three</span></span></code></pre>"},
  {"```elixir highlight_lines=1-2 highlight_lines_style=theme highlight_lines_class=hl\nfn a() {}\nfn b() {}\n```",
   [render: [full_info_string: true], syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line hl\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #282c34;\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #e06c75;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span>\n<span class=\"l-line hl\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #282c34;\" data-line=\"2\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">b</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir highlight_lines=1 highlight_lines_style=\"color: red;\" theme=dracula\nfn a() {}\n```",
   [render: [full_info_string: true], syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; color: red;\" data-line=\"1\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></span></code></pre>"},
  {"```elixir include_highlights\nfn a() {}\n```", [render: [full_info_string: true], syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span data-highlight=\"keyword\" style=\"color: #c678dd;\">fn</span> <span data-highlight=\"function.call\" style=\"color: #61afef;\">a</span><span data-highlight=\"punctuation.bracket\" style=\"color: #c678dd;\">()</span> <span data-highlight=\"punctuation.bracket\" style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir include_highlights=false\nfn a() {}\n```",
   [render: [full_info_string: true], syntax_highlight: [engine: :lumis, opts: [formatter: {:html_inline, [include_highlights: true]}]]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir pre_class='a b' title=\"app.rs\"\nfn a() {}\n```", [render: [full_info_string: true], syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis a b\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir highlight_lines=1\nfn a() {}\n```",
   [render: [full_info_string: true], syntax_highlight: [engine: :lumis, opts: [formatter: :html_linked]]],
   "<pre class=\"lumis\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line highlighted\" data-line=\"1\"><span class=\"l-keyword\">fn</span> <span class=\"l-function-call\">a</span><span class=\"l-punctuation-bracket\">()</span> <span class=\"l-punctuation-bracket\">{}</span></span></code></pre>"},
  {"```elixir highlight_lines=1 highlight_lines_class=mark pre_class=p\nfn a() {}\n```",
   [render: [full_info_string: true], syntax_highlight: [engine: :lumis, opts: [formatter: :html_linked]]],
   "<pre class=\"lumis p\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line mark\" data-line=\"1\"><span class=\"l-keyword\">fn</span> <span class=\"l-function-call\">a</span><span class=\"l-punctuation-bracket\">()</span> <span class=\"l-punctuation-bracket\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```",
   [syntax_highlight: [engine: :lumis, opts: [formatter: {:html_linked, [highlight_lines: %{lines: [1], class: "on"}]}]]],
   "<pre class=\"lumis\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line on\" data-line=\"1\"><span class=\"l-keyword\">fn</span> <span class=\"l-function-call\">a</span><span class=\"l-punctuation-bracket\">()</span> <span class=\"l-punctuation-bracket\">{}</span></span></code></pre>"},
  {"```elixir theme=github_light highlight_lines=1 highlight_lines_style=theme\nfn a() {}\n```",
   [
     render: [full_info_string: true],
     syntax_highlight: [engine: :lumis, opts: [formatter: {:html_multi_themes, [themes: [light: "github_light", dark: "github_dark"]]}]]
   ],
   "<pre class=\"lumis\" style=\"color: #1f2328; background-color: #ffffff;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #e7eaf0;\" data-line=\"1\"><span style=\"color: #cf222e;\">fn</span> <span style=\"color: #6639ba;\">a</span><span style=\"color: #1f2328;\">()</span> <span style=\"color: #1f2328;\">{}</span></span></code></pre>"},
  {"```elixir theme=dracula pre_class=b\nfn a() {}\nfn b() {}\n```",
   [
     render: [full_info_string: true],
     syntax_highlight: [
       engine: :lumis,
       opts: [
         formatter:
           {:html_multi_themes,
            [
              themes: [light: "github_light", dark: "github_dark"],
              default_theme: "light-dark()",
              pre_class: "a",
              include_highlights: true,
              highlight_lines: %{lines: [2]},
              header: %{open_tag: "<figure>", close_tag: "</figure>"}
            ]}
       ]
     ]
   ],
   "<figure><pre class=\"lumis b\" style=\"color: #f8f8f2; background-color: #282a36;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" data-line=\"1\"><span data-highlight=\"keyword\" style=\"color: #ff79c6;\">fn</span> <span data-highlight=\"variable\" style=\"color: #f8f8f2;\">a</span><span data-highlight=\"punctuation.bracket\" style=\"color: #f8f8f2;\">()</span> <span data-highlight=\"punctuation.bracket\" style=\"color: #f8f8f2;\">{}</span></span>\n<span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #44475a;\" data-line=\"2\"><span data-highlight=\"keyword\" style=\"color: #ff79c6;\">fn</span> <span data-highlight=\"function.call\" style=\"color: #50fa7b;\">b</span><span data-highlight=\"punctuation.bracket\" style=\"color: #f8f8f2;\">()</span> <span data-highlight=\"punctuation.bracket\" style=\"color: #f8f8f2;\">{}</span></span></code></pre>\n</figure>"},
  {"```elixir theme=Catppuccin_Latte highlight_lines=1\nfn a() {}\n```",
   [
     render: [full_info_string: true],
     syntax_highlight: [engine: :lumis, opts: [formatter: {:html_multi_themes, [themes: [light: "github_light", dark: "github_dark"]]}]]
   ],
   "<pre class=\"lumis\" style=\"color: #4c4f69; background-color: #eff1f5;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #e7eaf0;\" data-line=\"1\"><span style=\"color: #8839ef;\">fn</span> <span style=\"color: #1e66f5;\">a</span><span style=\"color: #7c7f93;\">()</span> <span style=\"color: #7c7f93;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```",
   [
     syntax_highlight: [
       engine: :lumis,
       opts: [formatter: {:html_multi_themes, [themes: [light: "github_light", dark: "github_dark"], default_theme: "light"]}]
     ]
   ],
   "<pre class=\"lumis lumis-themes github_dark github_light\" style=\"color:#1f2328; background-color:#ffffff; --lumis-dark:#e6edf3; --lumis-dark-bg:#0d1117;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color:#cf222e; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none; --lumis-dark:#ff7b72; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none;\">fn</span> <span style=\"color:#6639ba; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none; --lumis-dark:#d2a8ff; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none;\">a</span><span style=\"color:#1f2328; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none; --lumis-dark:#e6edf3; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none;\">()</span> <span style=\"color:#1f2328; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none; --lumis-dark:#e6edf3; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```",
   [
     syntax_highlight: [
       engine: :lumis,
       opts: [formatter: {:html_multi_themes, [themes: [light: "github_light", dark: "github_dark"], default_theme: "light-dark()"]}]
     ]
   ],
   "<pre class=\"lumis lumis-themes github_dark github_light\" style=\"color: #1f2328; color: light-dark(#1f2328, #e6edf3); background-color: #ffffff; background-color: light-dark(#ffffff, #0d1117);\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #cf222e; color: light-dark(#cf222e, #ff7b72);\">fn</span> <span style=\"color: #6639ba; color: light-dark(#6639ba, #d2a8ff);\">a</span><span style=\"color: #1f2328; color: light-dark(#1f2328, #e6edf3);\">()</span> <span style=\"color: #1f2328; color: light-dark(#1f2328, #e6edf3);\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```",
   [
     syntax_highlight: [
       engine: :lumis,
       opts: [formatter: {:html_multi_themes, [themes: [light: "github_light", dark: "github_dark"], highlight_lines: %{lines: [1]}]}]
     ]
   ],
   "<pre class=\"lumis lumis-themes github_dark github_light\" style=\"--lumis-dark:#e6edf3; --lumis-dark-bg:#0d1117; --lumis-light:#1f2328; --lumis-light-bg:#ffffff;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; --lumis-dark-bg:#3b4252; --lumis-light-bg:#e7eaf0;\" data-line=\"1\"><span style=\"--lumis-dark:#ff7b72; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none; --lumis-light:#cf222e; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none;\">fn</span> <span style=\"--lumis-dark:#d2a8ff; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none; --lumis-light:#6639ba; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none;\">a</span><span style=\"--lumis-dark:#e6edf3; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none; --lumis-light:#1f2328; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none;\">()</span> <span style=\"--lumis-dark:#e6edf3; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none; --lumis-light:#1f2328; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```",
   [
     syntax_highlight: [
       engine: :lumis,
       opts: [
         formatter:
           {:html_multi_themes, [themes: [light: "github_light", dark: "github_dark"], default_theme: "light", highlight_lines: %{lines: [1]}]}
       ]
     ]
   ],
   "<pre class=\"lumis lumis-themes github_dark github_light\" style=\"color:#1f2328; background-color:#ffffff; --lumis-dark:#e6edf3; --lumis-dark-bg:#0d1117;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #e7eaf0; --lumis-dark-bg:#3b4252;\" data-line=\"1\"><span style=\"color:#cf222e; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none; --lumis-dark:#ff7b72; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none;\">fn</span> <span style=\"color:#6639ba; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none; --lumis-dark:#d2a8ff; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none;\">a</span><span style=\"color:#1f2328; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none; --lumis-dark:#e6edf3; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none;\">()</span> <span style=\"color:#1f2328; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none; --lumis-dark:#e6edf3; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```",
   [
     syntax_highlight: [
       engine: :lumis,
       opts: [
         formatter:
           {:html_multi_themes, [themes: [light: "github_light", dark: "github_dark"], default_theme: "light-dark()", highlight_lines: %{lines: [1]}]}
       ]
     ]
   ],
   "<pre class=\"lumis lumis-themes github_dark github_light\" style=\"color: #1f2328; color: light-dark(#1f2328, #e6edf3); background-color: #ffffff; background-color: light-dark(#ffffff, #0d1117);\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #e7eaf0; background-color: light-dark(#e7eaf0, #3b4252);\" data-line=\"1\"><span style=\"color: #cf222e; color: light-dark(#cf222e, #ff7b72);\">fn</span> <span style=\"color: #6639ba; color: light-dark(#6639ba, #d2a8ff);\">a</span><span style=\"color: #1f2328; color: light-dark(#1f2328, #e6edf3);\">()</span> <span style=\"color: #1f2328; color: light-dark(#1f2328, #e6edf3);\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```",
   [
     sanitize: [add_generic_attributes: ["style"], filter_style_properties: ["color"]],
     syntax_highlight: [engine: :lumis, opts: [formatter: {:html_multi_themes, [themes: [light: "github_light", dark: "github_dark"]]}]]
   ],
   "<pre class=\"lumis lumis-themes github_dark github_light\" style=\"--lumis-dark:#e6edf3;--lumis-dark-bg:#0d1117;--lumis-light:#1f2328;--lumis-light-bg:#ffffff\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"--lumis-dark:#ff7b72;--lumis-dark-font-style:normal;--lumis-dark-font-weight:normal;--lumis-dark-text-decoration:none;--lumis-light:#cf222e;--lumis-light-font-style:normal;--lumis-light-font-weight:normal;--lumis-light-text-decoration:none\">fn</span> <span style=\"--lumis-dark:#d2a8ff;--lumis-dark-font-style:normal;--lumis-dark-font-weight:normal;--lumis-dark-text-decoration:none;--lumis-light:#6639ba;--lumis-light-font-style:normal;--lumis-light-font-weight:normal;--lumis-light-text-decoration:none\">a</span><span style=\"--lumis-dark:#e6edf3;--lumis-dark-font-style:normal;--lumis-dark-font-weight:normal;--lumis-dark-text-decoration:none;--lumis-light:#1f2328;--lumis-light-font-style:normal;--lumis-light-font-weight:normal;--lumis-light-text-decoration:none\">()</span> <span style=\"--lumis-dark:#e6edf3;--lumis-dark-font-style:normal;--lumis-dark-font-weight:normal;--lumis-dark-text-decoration:none;--lumis-light:#1f2328;--lumis-light-font-style:normal;--lumis-light-font-weight:normal;--lumis-light-text-decoration:none\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```", [syntax_highlight: [engine: :lumis, opts: [formatter: {:terminal, [theme: "dracula"]}]]],
   "<pre class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></span></code></pre>"},
  {"```elixir highlight_lines=1 theme=dracula\nfn a() {}\n```",
   [render: [full_info_string: true], syntax_highlight: [engine: :lumis, opts: [formatter: {:terminal, [theme: "dracula"]}]]],
   "<pre class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #3b4252;\" data-line=\"1\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```", [syntax_highlight: [engine: :lumis, opts: [formatter: :bbcode_scoped]]],
   "<pre class=\"lumis\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span>fn</span> <span>a</span><span>()</span> <span>{}</span></span></code></pre>"},
  {"```elixir highlight_lines=1 pre_class=b\nfn a() {}\n```",
   [render: [full_info_string: true], syntax_highlight: [engine: :lumis, opts: [formatter: :bbcode_scoped]]],
   "<pre class=\"lumis b\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top;\" data-line=\"1\"><span>fn</span> <span>a</span><span>()</span> <span>{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```\n\nafter",
   [
     syntax_highlight: [
       engine: :lumis,
       opts: [formatter: {:html_inline, [theme: "nord", header: %{open_tag: "<div class=\"snippet\">", close_tag: "</div>"}]}]
     ]
   ],
   "<div class=\"snippet\"><pre class=\"lumis\" style=\"color: #d8dee9; background-color: #2e3440;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #81a1c1;\">fn</span> <span style=\"color: #88c0d0;\">a</span><span style=\"color: #eceff4;\">()</span> <span style=\"color: #eceff4;\">{}</span></span></code></pre>\n</div>\n<p>after</p>"},
  {"```elixir\nfn a() {}\n```",
   [syntax_highlight: [engine: :lumis, opts: [formatter: {:html_linked, [header: %{open_tag: "<figure>", close_tag: "</figure>"}]}]]],
   "<figure><pre class=\"lumis\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span class=\"l-keyword\">fn</span> <span class=\"l-function-call\">a</span><span class=\"l-punctuation-bracket\">()</span> <span class=\"l-punctuation-bracket\">{}</span></span></code></pre>\n</figure>"},
  {"```elixir\nfn a() {}\n```",
   [
     syntax_highlight: [
       engine: :lumis,
       opts: [formatter: {:html_inline, [theme: "dracula", line_numbers: true, pre_class: "p", pre_attrs: [id: "x"], code_attrs: [class: "c"]]}]
     ]
   ],
   "<pre class=\"lumis p\" style=\"color: #f8f8f2; background-color: #282a36;\" id=\"x\"><code class=\"language-elixir c\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span class=\"l-line-number\" style=\"-webkit-user-select: none; user-select: none; color: #6272a4;\" aria-hidden=\"true\">1</span><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```",
   [syntax_highlight: [engine: :lumis, opts: [formatter: {:html_inline, [theme: "github_light", highlight_lines: %{lines: [1], style: :theme}]}]]],
   "<pre class=\"lumis\" style=\"color: #1f2328; background-color: #ffffff;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #e7eaf0;\" data-line=\"1\"><span style=\"color: #cf222e;\">fn</span> <span style=\"color: #6639ba;\">a</span><span style=\"color: #1f2328;\">()</span> <span style=\"color: #1f2328;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() { (1) }\n```", [syntax_highlight: [engine: :lumis, opts: [rainbow_brackets: true]]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\"><span style=\"color: #e06c75;\">(</span><span style=\"color: #e06c75;\">)</span></span> <span style=\"color: #c678dd;\"><span style=\"color: #e06c75;\">{</span></span> <span style=\"color: #c678dd;\"><span style=\"color: #e5c07b;\">(</span></span><span style=\"color: #d19a66;\">1</span><span style=\"color: #c678dd;\"><span style=\"color: #e5c07b;\">)</span></span> <span style=\"color: #c678dd;\"><span style=\"color: #e06c75;\">}</span></span></span></code></pre>"},
  {"```diff\n-a b\n+a c\n```", [syntax_highlight: [engine: :lumis, opts: [word_diff: true]]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-diff\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\">-a b</span>\n<span class=\"l-line\" data-line=\"2\">+a c</span></code></pre>"},
  {"```elixir {#id .c data-x=1}\nfn a() {}\n```",
   [extension: [fenced_code_attributes: true], render: [unsafe: true, attributes: true], syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis c\" style=\"color: #abb2bf; background-color: #282c34;\" data-x=\"1\" id=\"id\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir {.c style=\"x: y\"}\nfn a() {}\n```",
   [
     extension: [fenced_code_attributes: true],
     render: [unsafe: true, attributes: true],
     syntax_highlight: [engine: :lumis, opts: [formatter: {:html_inline, [theme: "dracula", pre_attrs: [class: "p", style: "a: b"]]}]]
   ],
   "<pre class=\"lumis p c\" style=\"color: #f8f8f2; background-color: #282a36; a: b; x: y\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></span></code></pre>"},
  {"```elixir {.c}\nfn a() {}\n```", [extension: [fenced_code_attributes: true], syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```\n\n`a{:elixir}`", [render: [sourcepos: true], syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>\n<p data-sourcepos=\"5:1-5:12\"><code class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\" data-sourcepos=\"5:1-5:12\"><span style=\"color: #e06c75;\">a</span></code></p>"},
  {"```elixir\nfn a() {}\n```", [render: [github_pre_lang: true], syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```math\nx^2\n```\n\n```elixir\nfn a() {}\n```", [extension: [math_code: true], syntax_highlight: [engine: :lumis]],
   "<pre><code class=\"language-math\" data-math-style=\"display\">x^2\n</code></pre>\n<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir\n%{a: 1}\n```\n\n`%{a: 1}{:elixir}`", [extension: [phoenix_heex: true], syntax_highlight: [engine: :lumis]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #abb2bf;\">%</span><span style=\"color: #c678dd;\">&lbrace;</span><span style=\"color: #e06c75;\">a: </span><span style=\"color: #d19a66;\">1</span><span style=\"color: #c678dd;\">&rbrace;</span></span></code></pre>\n<p><code class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><span style=\"color: #abb2bf;\">%</span><span style=\"color: #c678dd;\">&lbrace;</span><span style=\"color: #e06c75;\">a: </span><span style=\"color: #d19a66;\">1</span><span style=\"color: #c678dd;\">&rbrace;</span></code></p>"},
  {"`fn a() {}{:elixir}` `:ok` `{:ok}` `a{:nope}`", [syntax_highlight: [engine: :lumis]],
   "<p><code class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></code> <code>:ok</code> <code>{:ok}</code> <code class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\">a</code></p>"},
  {"`a`{.language-rust} `a{:x}`{.language-json} `a`{data-language=rust} `a{:elixir}`{.nohighlight}",
   [extension: [inline_code_attributes: true], syntax_highlight: [engine: :lumis]],
   "<p><code class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\">a</code> <code class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\">a{:x}</code> <code class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\">a</code> <code>a{:elixir}</code></p>"},
  {"`a`{#i .c .language-rust style=\"padding: 0\" k=v}",
   [extension: [inline_code_attributes: true], render: [unsafe: true, attributes: true], syntax_highlight: [engine: :lumis]],
   "<p><code class=\"lumis c language-rust\" style=\"color: #abb2bf; background-color: #282c34; padding: 0\" id=\"i\" k=\"v\">a</code></p>"},
  {"`a{:elixir}`\n\n```elixir\nfn a() {}\n```", [syntax_highlight: [engine: :lumis, inline_code: false]],
   "<p><code>a{:elixir}</code></p>\n<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"`a{:elixir}`",
   [syntax_highlight: [engine: :lumis, opts: [formatter: {:html_multi_themes, [themes: [light: "github_light", dark: "github_dark"]]}]]],
   "<p><code class=\"lumis lumis-themes github_dark github_light\" style=\"--lumis-dark:#e6edf3; --lumis-dark-bg:#0d1117; --lumis-light:#1f2328; --lumis-light-bg:#ffffff;\"><span style=\"--lumis-dark:#e6edf3; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none; --lumis-light:#1f2328; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none;\">a</span></code></p>"},
  {"`a{:elixir}`", [syntax_highlight: [engine: :lumis, opts: [formatter: :html_linked]]],
   "<p><code class=\"lumis\"><span class=\"l-variable\">a</span></code></p>"},
  {"`a{:elixir}`", [syntax_highlight: [engine: :lumis, opts: [formatter: {:terminal, [theme: "dracula"]}]]],
   "<p><code class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><span style=\"color: #f8f8f2;\">a</span></code></p>"},
  {"`a{:elixir}`", [syntax_highlight: [engine: :lumis, opts: [formatter: :bbcode_scoped]]], "<p><code class=\"lumis\"><span>a</span></code></p>"},
  {"`a{:elixir}`",
   [
     syntax_highlight: [
       engine: :lumis,
       opts: [formatter: {:html_inline, [theme: "nord", header: %{open_tag: "<div>", close_tag: "</div>"}, pre_class: "p"]}]
     ]
   ], "<p><code class=\"lumis\" style=\"color: #d8dee9; background-color: #2e3440;\"><span style=\"color: #d8dee9;\">a</span></code></p>"},
  {"```elixir\nfn a() {}\n```", [syntax_highlight: [engine: :lumis, opts: %{formatter: {:html_inline, [theme: "dracula"]}}]],
   "<pre class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```", [syntax_highlight: [engine: :lumis, opts: [formatter: {:html_inline, %{theme: "dracula"}}]]],
   "<pre class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```", [syntax_highlight: [engine: :lumis, opts: [formatter: {:html_inline, [theme: {:string, "dracula"}]}]]],
   "<pre class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```",
   [syntax_highlight: [engine: :lumis, opts: [formatter: {:html_multi_themes, [themes: %{light: "github_light", dark: "github_dark"}]}]]],
   "<pre class=\"lumis lumis-themes github_dark github_light\" style=\"--lumis-dark:#e6edf3; --lumis-dark-bg:#0d1117; --lumis-light:#1f2328; --lumis-light-bg:#ffffff;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"--lumis-dark:#ff7b72; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none; --lumis-light:#cf222e; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none;\">fn</span> <span style=\"--lumis-dark:#d2a8ff; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none; --lumis-light:#6639ba; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none;\">a</span><span style=\"--lumis-dark:#e6edf3; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none; --lumis-light:#1f2328; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none;\">()</span> <span style=\"--lumis-dark:#e6edf3; --lumis-dark-font-style:normal; --lumis-dark-font-weight:normal; --lumis-dark-text-decoration:none; --lumis-light:#1f2328; --lumis-light-font-style:normal; --lumis-light-font-weight:normal; --lumis-light-text-decoration:none;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```",
   [syntax_highlight: [engine: :lumis, opts: [formatter: {:html_linked, [header: [open_tag: "<figure>", close_tag: "</figure>"]]}]]],
   "<figure><pre class=\"lumis\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span class=\"l-keyword\">fn</span> <span class=\"l-function-call\">a</span><span class=\"l-punctuation-bracket\">()</span> <span class=\"l-punctuation-bracket\">{}</span></span></code></pre>\n</figure>"},
  {"```elixir\nfn a() {}\n```", [syntax_highlight: [engine: :lumis, opts: [budget: %{time_limit: 100}]]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```", [syntax_highlight: [engine: :lumis, opts: [annotations: [1]]]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```", [syntax_highlight: [formatter: {:html_inline, [theme: "dracula"]}]],
   "<pre class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></span></code></pre>"},
  {"```elixir theme=dracula\nfn a() {}\n```", [render: [full_info_string: true], syntax_highlight: [engine: :lumis, opts: [theme: "github_light"]]],
   "<pre class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></span></code></pre>"},
  {"```elixir highlight_lines=1\nfn a() {}\n```",
   [render: [full_info_string: true], syntax_highlight: [engine: :lumis, opts: [theme: "github_light"]]],
   "<pre class=\"lumis\" style=\"color: #1f2328; background-color: #ffffff;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #e7eaf0;\" data-line=\"1\"><span style=\"color: #cf222e;\">fn</span> <span style=\"color: #6639ba;\">a</span><span style=\"color: #1f2328;\">()</span> <span style=\"color: #1f2328;\">{}</span></span></code></pre>"},
  {"```elixir pre_class=b\nfn a() {}\n```", [render: [full_info_string: true], syntax_highlight: [engine: :lumis, opts: [pre_class: "a"]]],
   "<pre class=\"lumis b\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```", [syntax_highlight: [engine: :lumis, opts: [inline_style: true, formatter: :html_linked]]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir highlight_lines=1\nfn a() {}\n```", [render: [full_info_string: true], syntax_highlight: [engine: :lumis, opts: [inline_style: false]]],
   "<pre class=\"lumis\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line highlighted\" data-line=\"1\"><span class=\"l-keyword\">fn</span> <span class=\"l-function-call\">a</span><span class=\"l-punctuation-bracket\">()</span> <span class=\"l-punctuation-bracket\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```",
   [syntax_highlight: [engine: :lumis, opts: [inline_style: false, formatter: {:html_inline, [theme: "dracula", highlight_lines: %{lines: [1]}]}]]],
   "<pre class=\"lumis\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line l-highlighted\" data-line=\"1\"><span class=\"l-keyword\">fn</span> <span class=\"l-function-call\">a</span><span class=\"l-punctuation-bracket\">()</span> <span class=\"l-punctuation-bracket\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\n```", [syntax_highlight: [engine: :lumis, opts: [theme: "dracula", formatter: {:terminal, []}]]],
   "<pre class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></span></code></pre>"},
  {"`fn a() {}{:elixir}`", [syntax_highlight: [engine: :lumis, opts: [formatter: {:html_inline, [theme: "Dracula"]}]]],
   "<p><code class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></code></p>"},
  {"`fn a() {}{:elixir}`", [syntax_highlight: [engine: :lumis, opts: [formatter: {:html_inline, [theme: "GitHub_Light"]}]]],
   "<p><code class=\"lumis\" style=\"color: #1f2328; background-color: #ffffff;\"><span style=\"color: #cf222e;\">fn</span> <span style=\"color: #6639ba;\">a</span><span style=\"color: #1f2328;\">()</span> <span style=\"color: #1f2328;\">{}</span></code></p>"},
  {"`fn a() {}{:elixir}`", [syntax_highlight: [engine: :lumis, opts: [formatter: {:terminal, [theme: "Dracula"]}]]],
   "<p><code class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></code></p>"},
  {"```elixir\nfn a() {}\n```", [syntax_highlight: [engine: :lumis, opts: [theme: "Dracula"]]],
   "<pre class=\"lumis\" style=\"color: #f8f8f2; background-color: #282a36;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #ff79c6;\">fn</span> <span style=\"color: #50fa7b;\">a</span><span style=\"color: #f8f8f2;\">()</span> <span style=\"color: #f8f8f2;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\nfn b() {}\n```",
   [syntax_highlight: [engine: :lumis, opts: [inline_style: true, formatter: {:html_linked, [highlight_lines: %{lines: [2]}]}]]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #e06c75;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span>\n<span class=\"l-line l-highlighted\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; background-color: #282c34;\" data-line=\"2\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">b</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir\n// c\nfn a() {}\n```", [syntax_highlight: [engine: :lumis, opts: [formatter: {:terminal, [theme: "catppuccin_mocha"]}]]],
   "<pre class=\"lumis\" style=\"color: #cdd6f4; background-color: #1e1e2e;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #89dceb;\">/</span>/ <span style=\"color: #cdd6f4;\">c</span></span>\n<span class=\"l-line\" data-line=\"2\"><span style=\"color: #cba6f7;\">fn</span> <span style=\"color: #89b4fa;\">a</span><span style=\"color: #9399b2;\">()</span> <span style=\"color: #9399b2;\">{}</span></span></code></pre>"},
  {"`// c{:elixir}`", [syntax_highlight: [engine: :lumis, opts: [formatter: {:terminal, [theme: "catppuccin_mocha"]}]]],
   "<p><code class=\"lumis\" style=\"color: #cdd6f4; background-color: #1e1e2e;\"><span style=\"color: #89dceb;\">/</span>/ <span style=\"color: #cdd6f4;\">c</span></code></p>"},
  {"```elixir\n// c\n```", [syntax_highlight: [engine: :lumis, opts: [formatter: :terminal]]],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #56b6c2;\">/</span>/ <span style=\"color: #e06c75;\">c</span></span></code></pre>"},
  {"```elixir\nfn a() {}\nfn b() {}\n```",
   [
     syntax_highlight: [
       engine: :lumis,
       opts: [
         inline_style: true,
         formatter: {:html_multi_themes, [themes: [light: "github_light", dark: "dracula"], highlight_lines: %{lines: [2], style: "color: red;"}]}
       ]
     ]
   ],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #e06c75;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span>\n<span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top; color: red;\" data-line=\"2\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">b</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"},
  {"```elixir\nfn a() {}\nfn b() {}\n```",
   [
     syntax_highlight: [
       engine: :lumis,
       opts: [
         inline_style: true,
         formatter: {:html_multi_themes, [themes: [light: "github_light", dark: "dracula"], highlight_lines: %{lines: [2], style: nil}]}
       ]
     ]
   ],
   "<pre class=\"lumis\" style=\"color: #abb2bf; background-color: #282c34;\"><code class=\"language-elixir\" translate=\"no\" tabindex=\"0\" style=\"display: block; width: fit-content; min-width: 100%; overflow-wrap: anywhere;\"><span class=\"l-line\" data-line=\"1\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #e06c75;\">a</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span>\n<span class=\"l-line\" style=\"display: inline-block; width: 100%; min-height: 1lh; vertical-align: top;\" data-line=\"2\"><span style=\"color: #c678dd;\">fn</span> <span style=\"color: #61afef;\">b</span><span style=\"color: #c678dd;\">()</span> <span style=\"color: #c678dd;\">{}</span></span></code></pre>"}
]
