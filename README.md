# filemention.kak

> Type `@` in a prose buffer to fuzzy-pick a file and insert its path as an `@mention`.

A [Kakoune](https://kakoune.org) port of
[filemention.nvim](https://github.com/not-manu/filemention.nvim). When you
type `@` in a Markdown/AsciiDoc/commit buffer, an inline file picker opens;
pick a file and its project-relative path is inserted as a mention.

![demo](demo.gif)

```
See @                  ->   picker opens, choose docs/usage.md
See @docs/usage.md          mention inserted, you keep typing

Ref [@                 ->   choose docs/architecture.md
Ref [@architecture.md](docs/architecture.md)   markdown-link form
```

> The GIF is generated from [`demo.tape`](demo.tape) — regenerate with `vhs demo.tape`.

## Features

- **Type `@`** — opens the picker automatically in prose filetypes; inserts `@relative/path`.
- **Type `[@`** — inserts a Markdown link `[@basename](relative/path)`.
- **Native inline picker** — uses Kakoune's built-in completion menu, no terminal popup, no dependency on a fuzzy-finder UI.
- **Project-relative paths** — resolved against the git root, falling back to the working directory.
- **Non-destructive** — pressing `<esc>` in the picker leaves the literal `@` and returns you to insert mode; nothing is lost.
- **Scoped** — only active in configured prose filetypes, so it never interferes while editing code.
- **Continues your flow** — after a pick you are back in insert mode immediately after the inserted mention.

## Requirements

- Kakoune (with `prompt -shell-script-candidates`, present in current releases)
- [`fd`](https://github.com/sharkdp/fd) on `PATH` for the default finder (honours `.gitignore`). Any command that prints newline-separated paths works — see [Configuration](#configuration).

## Installation

### [plug.kak](https://github.com/andreyorst/plug.kak)

```kak
plug "saifulapm/filemention.kak"
```

### Manual

Clone the repo and source the file from your `kakrc`:

```sh
git clone https://github.com/saifulapm/filemention.kak ~/.config/kak/plugins/filemention.kak
```

```kak
source "%val{config}/plugins/filemention.kak/rc/filemention.kak"
```

## Usage

In a buffer whose filetype is in `filemention_filetypes` (default:
`markdown`, `asciidoc`, `git-commit`), while in insert mode:

| You type | Result |
| --- | --- |
| `@` | Picker opens. Filter, press `<ret>` → inserts `@relative/path` |
| `[@` | Picker opens. Filter, press `<ret>` → inserts `[@basename](relative/path)` |
| `@` then `<esc>` | Picker closes, the literal `@` stays, you keep typing |

## Configuration

All options have sensible defaults; set them in your `kakrc` to override.

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `filemention_filetypes` | `str-list` | `markdown asciidoc git-commit` | Filetypes the `@` trigger is active in. Plain text has no filetype in Kakoune; add specific filetypes (e.g. `mail`) as needed. |
| `filemention_command` | `str` | `fd` | File-finder command. |
| `filemention_args` | `str` | `--type=file --color=never` | Arguments passed to the finder. It must print newline-separated paths relative to its working directory. |
| `filemention_root` | `str` | `` (empty) | Directory mention paths are relative to. Empty = auto: git toplevel of the buffer, falling back to the working directory. |

### Examples

Use ripgrep instead of fd:

```kak
set-option global filemention_command 'rg'
set-option global filemention_args '--files --color=never'
```

Include hidden files, still honouring `.gitignore`:

```kak
set-option global filemention_args '--type=file --hidden --color=never'
```

Enable the trigger while writing emails too:

```kak
set-option -add global filemention_filetypes mail
```

## How it works

When `@` is inserted in an active buffer, an `InsertChar` hook records the
`@`'s byte coordinates (so placement is deterministic regardless of cursor
position — including at end-of-line), then opens
`prompt -menu -shell-script-candidates` fed by the finder. On selection the
`@` is re-selected by its stored coordinates and the path is appended after
it; on abort the literal `@` is kept. The trigger hook is installed and
removed per window as the filetype changes, so code buffers never pay for it.

## Credits

- [filemention.nvim](https://github.com/not-manu/filemention.nvim) by
  [@not-manu](https://github.com/not-manu) — the original idea.

## License

[MIT](LICENSE) © Saiful Islam
