# My Neovim Configuration

Neovim setup for C / C++ and C# (ASP.NET Core Web API) with Docker, built on [LazyVim](https://www.lazyvim.org) and managed with `lazy.nvim`. Everything LazyVim provides works as documented; this repo only adds the extras and overrides below.

## Layout

* `init.lua` - loads `config.lazy`.
* `lua/config/lazy.lua` - bootstraps `lazy.nvim`, imports LazyVim and the extras (`coding.blink`, `editor.snacks_picker`, `editor.snacks_explorer`, `lang.clangd`, `lang.docker`, `lang.yaml`, `lang.json`, `lang.sql`).
* `lua/config/options.lua`, `keymaps.lua` - personal options and keys (loaded by LazyVim).
* `lua/plugins/*.lua` - plugin additions and overrides of LazyVim defaults.

The `lang.dotnet` extra is deliberately **not** enabled: it configures OmniSharp, and C# here uses Roslyn via `roslyn.nvim`.

## What comes from LazyVim

* **`snacks.nvim`** - picker (files, grep, projects), explorer, dashboard, lazygit, indent guides, terminal, notifications.
* **`blink.cmp`** - autocomplete.
* **`which-key.nvim`**, **`noice.nvim`**, **`flash.nvim`**, **`mini.pairs`**, **`mini.ai`**, **`todo-comments.nvim`**, **`grug-far.nvim`**.
* **`bufferline.nvim`**, **`lualine.nvim`**, **`gitsigns.nvim`**, **`trouble.nvim`**, **`persistence.nvim`**.
* **`nvim-lspconfig`** + **`mason.nvim`** - language servers (`clangd`, `dockerls`, `docker_compose_language_service`, `yamlls`, `jsonls`, `sqls` through the extras).
* **`conform.nvim`** + **`nvim-lint`** - formatting (on save) and linting.
* **`nvim-treesitter`** - highlighting and parsing.

## Plugins added or customised here

* **`moonfly`** - Color scheme.
* **`roslyn.nvim`** - C# / ASP.NET Core language server (Roslyn), including Razor and `.cshtml`.
* **`conform.nvim`** - `csharpier` for C#; LSP formatting as fallback.
* **`mason.nvim`** - also installs `roslyn-language-server`, `netcoredbg`, `csharpier`.
* **`nvim-dap`** (+ `nvim-dap-ui`, `nvim-dap-virtual-text`) - Debugger using `netcoredbg`.
* **`neotest`** + **`neotest-dotnet`** - Run and debug .NET tests.
* **`harpoon`** (v2) - Hand-picked list of files per project with one-key jumps.
* **`aerial.nvim`** - Outline sidebar with the classes and methods of the current file.
* **`dropbar.nvim`** - Breadcrumbs above the code (`file > class > method`).
* **`diffview.nvim`** - Side-by-side diffs, file history and merge-conflict view.
* **`lsp_signature.nvim`** - Floating method signature with overloads while typing inside `()`.
* **`toggleterm.nvim`** - Terminal panel on `Ctrl+t`.
* **`neogen`** - Documentation comments (XML doc for C#).
* **`lualine.nvim`** - extended to show the attached LSP servers.
* `bin/` and `obj/` are excluded from file and grep search.

Requires `lazygit` installed on the system for `Space g g`.

---

## Keybindings Reference

`Space` is the **leader** key. Press `Space` and wait for the which-key popup to browse everything, including LazyVim's own mappings; the tables below cover the keys that matter most or are custom. Buffer-local LSP and git mappings only exist while a server or git repo is attached.

### General and Navigation

| Shortcut | Mode | Action | Description |
| :--- | :--- | :--- | :--- |
| `Space` + `p` + `v` | Normal | Open Netrw | Opens Neovim's built-in `Netrw` file browser. |
| `Space` + `e` | Normal | Explorer | Toggles the snacks file explorer (root dir). |
| `Space` + `f` + `f` | Normal | Find Files | File search from the project root. |
| `Space` + `Space` | Normal | Find Files | Same, LazyVim shortcut. |
| `Space` + `f` + `g` | Normal | Live Grep | Text search across the project (custom: LazyVim uses this for git files). |
| `Space` + `/` | Normal | Grep | LazyVim grep from the root dir. |
| `Space` + `f` + `r` | Normal | Recent Files | Recently opened files. |
| `Space` + `f` + `p` | Normal | Projects | Remembered projects; picking one switches to it. |
| `Space` + `a` | Normal | Harpoon: Add File | Adds the current file to the project's Harpoon list. |
| `Space` + `A` | Normal | Harpoon: Remove File | Removes the current file from the Harpoon list. |
| `Space` + `1` … `4` | Normal | Harpoon: Jump to File | Jumps to the 1st-4th file in the Harpoon list. |
| `Space` + `m` | Normal | Harpoon: Menu | Opens the list to reorder or remove files (`dd` removes a line, closing the menu saves). |
| `Ctrl` + `t` | Normal | Toggle Terminal | Opens or hides the integrated terminal. |
| `Ctrl` + `s` | Normal / Insert | Save File | Writes the file (in Insert mode also returns to Normal). |
| `j` + `k` | Insert | Escape | Leaves Insert mode. |
| `Space` + `n` + `f` | Normal | Generate Documentation | Neogen inserts a doc-comment template. |

### Start Screen (snacks dashboard)

| Shortcut | Action |
| :--- | :--- |
| `f` / `g` | Find file / Find text |
| `r` | Recent files |
| `c` | Config |
| `s` | Restore session |
| `n` | New file |
| `x` | Lazy Extras |
| `l` | Lazy |
| `q` | Quit |

### Tabs and Symbols

| Shortcut | Mode | Action | Description |
| :--- | :--- | :--- | :--- |
| `Shift` + `h` / `Shift` + `l` | Normal | Previous / Next Tab | Cycles through open files. |
| `Space` + `b` + `d` | Normal | Close Tab | Closes the current buffer. |
| `Space` + `b` + `o` | Normal | Close Other Tabs | Closes every tab except the current one. |
| `Space` + `b` + `p` | Normal | Pick Tab | Shows a letter on each tab; press it to jump there. |
| `Space` + `b` + `P` | Normal | Pin Tab | Toggles pinning of the tab. |
| `Space` + `;` | Normal | Pick Breadcrumb | Selects a symbol in the breadcrumb bar (dropbar). |
| `Space` + `o` | Normal | Outline | Toggles the symbol outline sidebar (aerial). |

### Problems Panel (trouble)

| Shortcut | Mode | Action | Description |
| :--- | :--- | :--- | :--- |
| `Space` + `x` + `x` | Normal | Project Problems | Diagnostics of the whole project. |
| `Space` + `x` + `X` | Normal | File Problems | Diagnostics of the current file. |
| `Space` + `x` + `r` | Normal | References Panel | LSP references of the symbol under the cursor. |
| `Space` + `x` + `s` | Normal | Symbols Panel | Symbols of the current file. |
| `Space` + `x` + `q` | Normal | Quickfix List | Toggles the quickfix list. |

### Sessions (persistence)

| Shortcut | Mode | Action | Description |
| :--- | :--- | :--- | :--- |
| `Space` + `q` + `s` | Normal | Restore Session | Restores the saved session for the current folder. |
| `Space` + `q` + `l` | Normal | Restore Last Session | Restores the most recent session. |
| `Space` + `q` + `S` | Normal | Select Session | Pick a saved session from a list. |
| `Space` + `q` + `d` | Normal | Don't Save Session | Stops saving the current session. |

### Terminal Mode

| Shortcut | Mode | Action | Description |
| :--- | :--- | :--- | :--- |
| `Esc` `Esc` | Terminal | Leave Terminal Mode | Returns to Normal mode (a single `Esc` still goes to the program inside). |
| `j` + `k` | Terminal | Leave Terminal Mode | Quick alternative. |
| `Ctrl` + `h` / `j` / `k` / `l` | Terminal | Move Between Windows | LazyVim default window navigation. |

### LSP (when a server is attached)

| Shortcut | Mode | Action | Description |
| :--- | :--- | :--- | :--- |
| `K` | Normal | Hover | Documentation for the symbol under the cursor. |
| `Ctrl` + `k` | Insert | Toggle Signature Help | Shows or hides the method signature inside `()`. |
| `Ctrl` + `n` | Insert | Next Overload | Cycles through overloads in the signature window. |
| `g` + `d` | Normal | Go to Definition | Jumps to the definition. |
| `g` + `D` | Normal | Go to Declaration | Jumps to the declaration. |
| `g` + `r` | Normal | References | Lists all references. |
| `g` + `i` / `g` + `I` | Normal | Go to Implementation | Jumps to the implementation. |
| `g` + `y` | Normal | Go to Type Definition | Jumps to the symbol's type. |
| `Space` + `r` + `n` or `Space` + `c` + `r` | Normal | Rename Symbol | Renames across the project. |
| `Space` + `c` + `a` | Normal | Code Action | Quick fixes and refactorings. |
| `Space` + `c` + `d` | Normal | Line Diagnostics | Floating window with the line's diagnostics. |
| `[` + `d` / `]` + `d` | Normal | Previous / Next Diagnostic | Jumps between diagnostics. |

### Git (gitsigns, inside a git repo)

| Shortcut | Mode | Action | Description |
| :--- | :--- | :--- | :--- |
| `]` + `h` / `[` + `h` | Normal | Next / Previous Hunk | Jumps between changed blocks. |
| `Space` + `h` + `p` | Normal | Preview Hunk | Shows the diff of the hunk under the cursor. |
| `Space` + `h` + `s` | Normal | Stage Hunk | Stages just that hunk. |
| `Space` + `h` + `r` | Normal | Reset Hunk | Discards the hunk's changes. |
| `Space` + `h` + `b` | Normal | Blame Line | Shows who last changed the line. |

LazyVim's own `Space g h ...` hunk mappings also work.

### Source Control (lazygit, diffview)

| Shortcut | Mode | Action | Description |
| :--- | :--- | :--- | :--- |
| `Space` + `g` + `g` | Normal | Lazygit | Opens lazygit (LazyVim). |
| `Space` + `g` + `d` | Normal | Diff View | Diffview of all changed files. |
| `Space` + `g` + `f` | Normal | File History | Git history of the current file. |
| `Space` + `g` + `p` | Normal | Project History | Git history of the whole project. |
| `Space` + `g` + `q` | Normal | Close Diff View | Closes the diff or history view. |

### Debugging (nvim-dap)

| Shortcut | Mode | Action | Description |
| :--- | :--- | :--- | :--- |
| `F5` | Normal | Start / Continue | Starts a debug session or continues. |
| `F9` or `Space` + `d` + `b` | Normal | Toggle Breakpoint | Sets or removes a breakpoint. |
| `F10` | Normal | Step Over | Runs the current line. |
| `F11` | Normal | Step Into | Steps into the call. |
| `F12` | Normal | Step Out | Runs until the current function returns. |
| `Space` + `d` + `u` | Normal | Toggle Debug UI | Shows or hides the debugger panels. |
| `Space` + `d` + `x` | Normal | Stop Debugging | Terminates the session. |

### Tests (neotest)

| Shortcut | Mode | Action | Description |
| :--- | :--- | :--- | :--- |
| `Space` + `t` + `t` | Normal | Run Nearest Test | Runs the test under the cursor. |
| `Space` + `t` + `f` | Normal | Run File Tests | Runs every test in the file. |
| `Space` + `t` + `a` | Normal | Run All Tests | Runs the whole test suite. |
| `Space` + `t` + `d` | Normal | Debug Nearest Test | Runs the nearest test under the debugger. |
| `Space` + `t` + `s` | Normal | Test Summary | Toggles the test tree panel. |
| `Space` + `t` + `o` | Normal | Test Output | Opens the output of the last test. |

### Autocomplete Menu (blink.cmp, "enter" preset)

| Shortcut | Mode | Action | Description |
| :--- | :--- | :--- | :--- |
| `Ctrl` + `Space` | Insert | Manual Completion / Docs | Opens the completion list or its documentation. |
| `Ctrl` + `b` / `Ctrl` + `f` | Completion | Scroll Docs | Scrolls the documentation panel. |
| `Ctrl` + `e` | Completion | Hide | Closes the menu without applying anything. |
| `Enter` | Completion | Confirm | Accepts the highlighted item. |
