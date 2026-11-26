# .dotfiles

My personal Neovim, tmux, Ghostty, and zsh configs.

## Neovim language tooling

Requires Neovim 0.12 or newer. Start Neovim from the project directory in a
shell with the project's Ruby/Go/Rust environment active (mise for Ruby/Go,
Rustup for Rust).

A language server is a separate program that understands your code. Neovim
talks to it for navigation, completion, diagnostics, rename, and code actions.
Installing a server and enabling it are separate steps:

| Part | Responsibility | Configuration |
| --- | --- | --- |
| Mason + mason-tool-installer | Install missing servers and formatter executables | `lua/plugins/lsp.lua` |
| nvim-lspconfig | Supply server commands, filetypes, and project-root detection | Plugin defaults |
| Neovim `vim.lsp.config` / `vim.lsp.enable` | Apply settings and start Ruby, Go, and Lua servers | `lua/plugins/lsp.lua` |
| Rustaceanvim | Start and extend rust-analyzer; it is the only Rust LSP owner | `lua/plugins/rustaceanvim.lua` |
| Blink | Show completion suggestions and expand snippets with Neovim's built-in engine | `lua/plugins/completion.lua` |
| Conform | Format on save or with `<leader>f` | `lua/plugins/formatting.lua` |
| Snacks | Navigation pickers, reference highlights, and inlay-hint toggle | `lua/plugins/misc.lua` |

Mason's executable directory is **appended** to PATH. Tools from the active
project environment take precedence over Mason's fallback installations.
Servers are enabled explicitly, so installing another server in `:Mason`
does not automatically start it.

### Languages

| Language | Server | Formatting |
| --- | --- | --- |
| Ruby | `ruby_lsp` (executable: `ruby-lsp`) | Ruby LSP selects a supported formatter from the project bundle, such as RuboCop |
| Go | `gopls`, with Staticcheck enabled | Conform runs `goimports`, then `gofumpt`; gopls is the fallback |
| Rust | `rust-analyzer`, managed by Rustaceanvim | rust-analyzer runs the toolchain's `rustfmt` |
| Lua (for this config) | `lua_ls` (executable: `lua-language-server`), with LazyDev | Conform runs StyLua |

For Ruby, run `bundle install` for the project. Ruby LSP manages its own
`.ruby-lsp` bundle and uses the project's dependencies. Add the formatter you
want to the project's development gems; a globally installed RuboCop is not
the formatting policy. Rails projects can also use the `ruby-lsp-rails` add-on.
When switching Ruby versions, restart Neovim from the newly activated shell.

For Rust, install the language tools for each toolchain you use:

```sh
rustup component add rust-analyzer rust-src rustfmt clippy
```

Keep rust-analyzer with Rustup so it follows `rust-toolchain.toml`. Do not
also enable `rust_analyzer` through nvim-lspconfig. Rustaceanvim uses Clippy
for checks when it is available.

### Daily use and troubleshooting

- `gd`, `gr`, `gI`, `gy`: definitions, references, implementations, and types.
- `K`: hover documentation.
- `<leader>cr` / `<leader>ca`: rename / code action.
- `<leader>uh`: toggle inlay hints (off initially).
- `<leader>f`: format the buffer or visual selection; saves also format.
- `:Mason`: inspect installed tools; `:MasonToolsInstall` installs missing tools.
- `:checkhealth vim.lsp`: inspect enabled servers and attached clients.
- `:lua =vim.lsp.get_clients({ bufnr = 0 })`: inspect this buffer's clients.
- `:ConformInfo`: inspect the buffer's formatter and its executable path.
- `:checkhealth rustaceanvim`: diagnose Rust-specific setup.
- `:LspLog`: inspect server communication and startup errors.

If navigation or completion is missing, first check that a server is attached
to the current buffer. If formatting is missing, check `:ConformInfo`; Ruby
and Rust also need their server attached because they format through LSP.
