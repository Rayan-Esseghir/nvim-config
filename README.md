# Neovim & VS Code Configuration (Windows 11)

A fast, ergonomic **Neovim** setup for Windows 11 designed to match **Vimium C** muscle memory—featuring **zero `Ctrl` or `Alt` overrides**, `<Space>` leader shortcuts, automatic Windows clipboard sync, and matching **VS Code** (`VSCodeVim`) keybindings.

## Design Philosophy
- **Zero `Ctrl` / `Alt` overrides:** Leaves all Windows Terminal, OS, and window-manager shortcuts untouched.
- **Unified muscle memory across Chrome, Neovim, and VS Code:** Mirrors browser habits—`H` / `L` switches open files/tabs, `,` jumps to the previous file/tab, `J` / `K` scrolls half-pages, and `<Space>` acts as the leader key.
- **System clipboard integration:** `y` and `p` read and write directly to the Windows clipboard (`unnamedplus`).

---

## Complete Keyboard Reference

### 1. Modes & Escaping
| Key | Mode | Action |
| :--- | :--- | :--- |
| `i` / `a` | Normal | Enter **Insert Mode** before / after cursor |
| `I` / `A` | Normal | Enter **Insert Mode** at start / end of line |
| `o` / `O` | Normal | Open new line below / above and enter **Insert Mode** |
| `v` / `V` | Normal | Enter character-wise / line-wise **Visual Mode** |
| `:` | Normal | Enter **Command-Line Mode** |
| `jk` | Insert | **Custom:** Exit Insert Mode (`Esc`) |
| `Esc` | Any | Return to **Normal Mode** |

### 2. Navigation & Scrolling
| Key | Mode | Action |
| :--- | :--- | :--- |
| `h` / `j` / `k` / `l` | Normal | Move cursor left / down / up / right |
| `J` / `K` | Normal | **Custom:** Scroll half-page down / up and center cursor |
| `gg` / `G` | Normal | Jump to top / bottom of file |
| `0` / `^` / `$` | Normal | Jump to column 0 / first non-blank character / end of line |
| `w` / `b` / `e` | Normal | Jump forward to word start / backward to word start / to word end |
| `f{char}` / `t{char}` | Normal | Jump **onto** / right **before** next `{char}` on line (`;` repeats forward) |
| `%` | Normal | Jump between matching brackets `()`, `[]`, `{}` |
| `{` / `}` | Normal | Jump up / down by blank-line paragraph |

### 3. Open Files (Buffers / Tabs), Splits & Saving
| Key | Mode | Action |
| :--- | :--- | :--- |
| `H` / `L` | Normal | **Custom:** Previous / Next open file |
| `,` | Normal | **Custom:** Jump to previously visited file |
| `g0` / `g$` | Normal | **Custom:** Go to first / last open file |
| `<Space>n` | Normal | **Custom:** Create new empty file |
| `<Space>s` | Normal | **Custom:** Save current file |
| `<Space>d` | Normal | **Custom:** Close current file |
| `<Space>x` | Normal | **Custom:** Close all other open files |
| `<Space>v` | Normal | **Custom:** Split screen vertically |
| `<Space>w` | Normal | **Custom:** Switch between split windows |
| `<Space>q` | Normal | **Custom:** Quit current window / editor |

### 4. Editing, Undo & Text Objects
| Key | Mode | Action |
| :--- | :--- | :--- |
| `u` / `U` | Normal | Undo / **Custom:** Redo (`<C-r>`) |
| `x` | Normal | Delete character under cursor |
| `dd` / `yy` / `cc` | Normal | Delete / Copy (yank) / Change entire current line |
| `p` / `P` | Normal | Paste after / before cursor (synced with Windows clipboard) |
| `.` | Normal | Repeat last edit |
| `ciw` / `diw` / `yiw` | Normal | Change / Delete / Copy **i**nner **w**ord |
| `ci"` / `di"` / `yi"` | Normal | Change / Delete / Copy text inside `"quotes"` |
| `ci(` / `ci{` / `ci[` | Normal | Change text inside `()`, `{}`, or `[]` |
| `vi{` / `va{` | Normal | Visually select inside / around `{}` block |

### 5. Visual Mode Actions
| Key | Mode | Action |
| :--- | :--- | :--- |
| `<` / `>` | Visual | **Custom:** Indent selection left / right and keep highlighted |
| `J` / `K` | Visual | **Custom:** Move selected lines down / up |
| `y` / `d` / `c` | Visual | Copy / Delete / Change highlighted text |

### 6. Search & Replace
| Key | Mode | Action |
| :--- | :--- | :--- |
| `/` / `?` | Normal | Search forward / backward in file (`Enter` to jump) |
| `n` / `N` | Normal | Next / Previous search match |
| `*` / `#` | Normal | Search forward / backward for exact word under cursor |
| `<Space>h` | Normal | **Custom:** Clear search highlights |
| `:%s/old/new/gc` | Command | Replace `old` with `new` across entire file (asks confirmation) |

---

## Neovim Plugins & Plugin Keybindings

### File Explorer (`neo-tree.nvim`)
| Key | Context | Action |
| :--- | :--- | :--- |
| `<Space>e` | Normal | **Custom:** Toggle sidebar file explorer |
| `Enter` / `l` | Neo-tree | Open file or expand folder |
| `h` | Neo-tree | Collapse folder |
| `a` | Neo-tree | Add new file or folder (end name with `/` for a folder) |
| `r` / `d` | Neo-tree | Rename / Delete file or folder |
| `c` / `x` / `p` | Neo-tree | Copy / Cut / Paste file |
| `H` | Neo-tree | Toggle hidden files (dotfiles) |

### Fuzzy Finder (`telescope.nvim`)
| Key | Context | Action |
| :--- | :--- | :--- |
| `<Space>o` | Normal | **Custom:** Fuzzy find files by name |
| `<Space>/` | Normal | **Custom:** Fuzzy search text inside current file |
| `Enter` | Telescope | Open selected result |
| `Esc` | Telescope | Close Telescope |

### Code Commenting (`Comment.nvim`) & Maintenance
| Key / Command | Mode | Action |
| :--- | :--- | :--- |
| `gcc` | Normal | Toggle comment on current line |
| `gc` | Visual | Toggle comment on selected lines |
| `:Lazy` | Command | Open `lazy.nvim` plugin manager (`U` updates plugins, `q` closes) |
| `:checkhealth` | Command | Verify Neovim and plugin health |

---

## Cross-App Muscle Memory Map (Chrome ↔ Neovim ↔ VS Code)

| Key | Vimium C (Chrome) | Neovim | VS Code (`VSCodeVim`) |
| :--- | :--- | :--- | :--- |
| `h` / `j` / `k` / `l` | Scroll left / down / up / right | Move cursor left / down / up / right | Move cursor left / down / up / right |
| `J` / `K` | Scroll half-page down / up | Scroll half-page down / up | Scroll half-page down / up |
| `H` / `L` | Previous / Next tab | Previous / Next open file | Previous / Next editor tab |
| `,` | Jump to previous tab | Jump to previous file | Jump to previous editor tab |
| `g0` / `g$` | First / Last tab | First / Last open file | First / Last editor tab |
| `u` / `U` | Restore closed tab | Undo / Redo | Undo / Redo |
| `y` / `p` | Copy / Open URL | Copy / Paste (Windows clipboard) | Copy / Paste (Windows clipboard) |
| `v` | Visual mode | Visual mode | Visual mode |
| `` ` `` / `jk` | `` ` `` exits mode (`Esc`) | `jk` exits Insert Mode (`Esc`) | `jk` exits Insert Mode (`Esc`) |
| `<Space>o` | *(Uses `o` for Vomnibar)* | Fuzzy find files (`Telescope`) | Quick Open files (`Ctrl+P`) |
| `<Space>e` | *(Browser)* | Toggle file tree (`Neo-tree`) | Toggle primary sidebar |
| `<Space>d` | Duplicate tab | Close current file | Close active editor |
| `<Space>x` | Close other tabs | Close other open files | Close other editors |

---

## Installation

### 1. Neovim Setup (Windows 11)
1. Install **Neovim** (`winget install Neovim.Neovim`) and **Git** (`winget install Git.Git`).
2. Clone this repository into your local Neovim config directory:
   ```powershell
   git clone [https://github.com/Rayan-Esseghir/nvim-config.git](https://github.com/Rayan-Esseghir/nvim-config.git) "$env:LOCALAPPDATA\nvim"
   ```
3. Launch `nvim`—`lazy.nvim` will automatically install all plugins and apply the **Tokyo Night** colorscheme.

### 2. VS Code Setup (`VSCodeVim`)
1. Open **VS Code**, press `Ctrl + Shift + X` to open Extensions, search for **`Vim`** (`vscodevim.vim`), and click **Install**.
2. Press `Ctrl + Shift + P`, type **`Preferences: Open User Settings (JSON)`**, and press `Enter`.
3. Paste the following properties inside the outer `{ ... }` braces of your `settings.json` (make sure there is a comma after the previous setting) and save (`Ctrl + S`):

```json
  "vim.leader": "<space>",
  "vim.useSystemClipboard": true,
  "vim.useCtrlKeys": false,
  "vim.ignorecase": true,
  "vim.smartcase": true,
  "vim.insertModeKeyBindings": [
    { "before": ["j", "k"], "after": ["<Esc>"] }
  ],
  "vim.normalModeKeyBindingsNonRecursive": [
    { "before": ["J"], "after": ["<C-d>", "z", "z"] },
    { "before": ["K"], "after": ["<C-u>", "z", "z"] },
    { "before": ["H"], "commands": ["workbench.action.previousEditor"] },
    { "before": ["L"], "commands": ["workbench.action.nextEditor"] },
    { "before": [","], "commands": ["workbench.action.openPreviousRecentlyUsedEditorInGroup"] },
    { "before": ["g", "0"], "commands": ["workbench.action.firstEditorInGroup"] },
    { "before": ["g", "$"], "commands": ["workbench.action.lastEditorInGroup"] },
    { "before": ["U"], "after": ["<C-r>"] },
    { "before": ["<leader>", "s"], "commands": ["workbench.action.files.save"] },
    { "before": ["<leader>", "q"], "commands": ["workbench.action.closeActiveEditor"] },
    { "before": ["<leader>", "d"], "commands": ["workbench.action.closeActiveEditor"] },
    { "before": ["<leader>", "x"], "commands": ["workbench.action.closeOtherEditors"] },
    { "before": ["<leader>", "v"], "commands": ["workbench.action.splitEditor"] },
    { "before": ["<leader>", "w"], "commands": ["workbench.action.focusNextGroup"] },
    { "before": ["<leader>", "n"], "commands": ["workbench.action.files.newUntitledFile"] },
    { "before": ["<leader>", "h"], "after": [":", "n", "o", "h", "<CR>"] },
    { "before": ["<leader>", "e"], "commands": ["workbench.action.toggleSidebarVisibility"] },
    { "before": ["<leader>", "o"], "commands": ["workbench.action.quickOpen"] },
    { "before": ["<leader>", "/"], "commands": ["actions.find"] }
  ],
  "vim.visualModeKeyBindingsNonRecursive": [
    { "before": ["<"], "after": ["<", "g", "v"] },
    { "before": [">"], "after": [">", "g", "v"] },
    { "before": ["J"], "commands": ["editor.action.moveLinesDownAction"] },
    { "before": ["K"], "commands": ["editor.action.moveLinesUpAction"] }
  ]
```

*(Note: `"vim.useCtrlKeys": false` keeps standard Windows `Ctrl+C`, `Ctrl+V`, `Ctrl+F`, and `Ctrl+P` working normally alongside your Vim bindings, and `gcc` / `gc` line commenting works out of the box in `VSCodeVim`.)*
