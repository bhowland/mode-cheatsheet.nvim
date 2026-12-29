# mode-cheatsheet.nvim

A cheat sheet that sits in a column on the right edge of Neovim, stays open while you work, and switches its list of commands whenever you change mode: Normal, Insert, Visual, Command-line or Replace.

<table>
  <tr>
    <th>Normal</th>
    <th>Insert</th>
    <th>Visual</th>
    <th>Command-line</th>
  </tr>
  <tr>
    <td valign="top"><img src="screenshots/normal.png" alt="Normal mode cheat sheet" width="200"></td>
    <td valign="top"><img src="screenshots/insert.png" alt="Insert mode cheat sheet" width="200"></td>
    <td valign="top"><img src="screenshots/visual.png" alt="Visual mode cheat sheet" width="200"></td>
    <td valign="top"><img src="screenshots/command.png" alt="Command-line mode cheat sheet" width="200"></td>
  </tr>
</table>

Each entry shows the action and its keys on one line, with a short description underneath in a dimmer color. It ships with about 110 commands, grouped under headings such as Move, Edit, Search, Files & buffers, Code, and Marks & macros.

## Features

- **Follows your mode.** The list changes the moment you enter Insert, Visual, Command-line, Replace or Terminal mode.
- **Ignores pickers.** Typing in a search box such as the file finder doesn't switch the column to the Insert list.
- **Stays out of the way.** The cursor never lands in the column (`Ctrl-w l` skips it), and `:q` on your last file still quits Neovim.
- **Scrollable.** Use the mouse wheel over the column, or `Ctrl-Alt-d` / `Ctrl-Alt-u` from any mode, including Insert. ▲/▼ markers show when there's more above or below, and each mode remembers how far you scrolled.
- **Matches your colorscheme**, and updates when you switch themes.
- **Hides itself** when the window is too narrow, and comes back when there's room again.
- **Works with tabs and sessions.** Every tab gets its own column, and the column is left out of [persistence.nvim](https://github.com/folke/persistence.nvim) sessions.

## Requirements

A recent Neovim with non-focusable split windows is required. It's tested on **0.12**.

The built-in lists include [LazyVim](https://www.lazyvim.org/) keymaps such as `Space Space`, `Space e` and `Space c a`. On a different setup, replace them with your own (see [Your own lists](#your-own-lists)).

## Install

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "bhowland/mode-cheatsheet.nvim",
  main = "mode_cheatsheet",
  event = "VeryLazy",
  opts = {},
}
```

Or with any plugin manager, call `setup()` yourself:

```lua
require("mode_cheatsheet").setup()
```

## Usage

| Keys | What it does |
| --- | --- |
| `<leader>uk` | Show or hide the column |
| `Ctrl-Alt-d` / `Ctrl-Alt-u` | Scroll the column down or up (works in every mode) |
| Mouse wheel over the column | Scroll it |
| `:ModeCheatsheet` | Show or hide the column |

## Options

These are the defaults:

```lua
opts = {
  -- Show the column as soon as setup() runs.
  enabled = true,
  -- Columns that must stay free for code; narrower than this and it hides.
  min_editor_width = 60,
  -- Set any key to false to skip mapping it.
  keys = {
    toggle = "<leader>uk",
    scroll_down = "<C-M-d>",
    scroll_up = "<C-M-u>",
  },
  -- Replace any mode's list (see below).
  sheets = nil,
  -- Mode changes in these windows leave the column as it was. A list you
  -- pass replaces this one. Prompt buffers are always ignored.
  ignore_filetypes = {
    "snacks_picker_input",
    "snacks_picker_list",
    "snacks_input",
    "TelescopePrompt",
    "fzf",
    "neo-tree-popup",
    "lazy",
    "mason",
  },
}
```

### Your own lists

Each mode's list contains entries of the form `{ "Action", "keys", "description" }`, and `{ section = "Heading" }` starts a new group. A list you pass replaces that mode's built-in list. Modes you leave out keep theirs.

```lua
opts = {
  sheets = {
    insert = {
      title = "INSERT",
      { section = "Basics" },
      { "Back to normal", "Esc", "Leave insert mode" },
      { "Delete word", "Ctrl-w", "Delete the word before cursor" },
    },
  },
}
```

The mode keys are `normal`, `insert`, `visual`, `command`, `replace` and `terminal`.

### Colors

Each highlight group links to a standard one by default. Override any of them in your config:

| Group | Default link | Used for |
| --- | --- | --- |
| `ModeCheatsheetTitle` | `Title` | Mode name at the top |
| `ModeCheatsheetSection` | `Function` | Section headings |
| `ModeCheatsheetAction` | `Normal` | Action names |
| `ModeCheatsheetKeys` | `Special` | Key combos |
| `ModeCheatsheetDesc` | `Comment` | Descriptions |
| `ModeCheatsheetMore` | `Special` | ▲/▼ more markers |

## Help

Run `:help mode-cheatsheet` inside Neovim for the full reference.

## License

MIT
