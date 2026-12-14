# Neovim Configuration (LazyVim — Windows 11)

Personal, high-performance Neovim configuration built on [LazyVim](https://github.com/LazyVim/LazyVim), configured for Windows 11 and stored in `C:\projects\nvim-config`.

---

## 1. Prerequisites & System Dependencies

Install all required tools before setting up this configuration on a new Windows machine:

| Tool | Purpose | Installation Command |
| :--- | :--- | :--- |
| **Neovim (`v0.12.7+`)** | Core editor (`v0.11.2+` minimum required) | `winget install --id Neovim.Neovim -e` |
| **Git** | Plugin cloning & version control | `winget install --id Git.Git -e` |
| **MinGW (`gcc`)** | C compiler required to build Tree-sitter parsers | `winget install --id BrechtSanders.WinLibs.POSIX.UCRT -e` |
| **tree-sitter-cli** | Compiles and updates syntax highlighting grammars | `npm install -g --allow-scripts=tree-sitter-cli tree-sitter-cli` |
| **ripgrep (`rg`)** | Live project-wide text search (`<Space>/` & `<Space>sg`) | `winget install --id BurntSushi.ripgrep.MSVC -e` |
| **fd** | Fast file finder (`<Space><Space>` & `<Space>ff`) | `winget install --id sharkdp.fd -e` |
| **lazygit** | Terminal Git UI (`<Space>gg`) | `winget install --id JesseDuffield.lazygit -e` |
| **Nerd Font** | Renders file, Git, and UI icons properly | `winget install --id DEVCOM.JetBrainsMonoNerdFont -e` |

> **Important:** After installing dependencies via `winget` or `npm`, close and reopen PowerShell so Windows reloads your updated `PATH`. Also set your Windows Terminal profile font (`Settings → Profiles → Appearance → Font face`) to **JetBrainsMono Nerd Font**.

---

## 2. Installation (New Windows Machine)

### Step 1: Back up any existing Neovim folders
```powershell
Move-Item "$env:LOCALAPPDATA\nvim" "$env:LOCALAPPDATA\nvim.bak" -ErrorAction SilentlyContinue
Move-Item "$env:LOCALAPPDATA\nvim-data" "$env:LOCALAPPDATA\nvim-data.bak" -ErrorAction SilentlyContinue
```

### Step 2: Clone into `C:\projects\nvim-config` and link to `%LOCALAPPDATA%\nvim`
Keeping the repository in `C:\projects\nvim-config` and creating a Windows directory junction at `%LOCALAPPDATA%\nvim` lets you manage Git cleanly from your projects folder while Neovim reads changes automatically:

```powershell
New-Item -ItemType Directory -Path "C:\projects" -Force | Out-Null
git clone https://github.com/Rayan-Esseghir/nvim-config.git "C:\projects\nvim-config"
cmd /c mklink /J "$env:LOCALAPPDATA\nvim" "C:\projects\nvim-config"
```

### Step 3: Bootstrap Plugins & Verify
1. Launch Neovim:
   ```powershell
   nvim
   ```
2. Wait for `lazy.nvim` to download all plugins and compile Tree-sitter parsers automatically.
3. Run the health check inside Neovim to confirm every dependency passes:
   ```vim
   :LazyHealth
   ```

---

## 3. Repository Structure & Installed Plugins

```text
C:\projects\nvim-config\
├── init.lua                # Bootstrap entry point (loads config.lazy)
├── lazy-lock.json          # Exact pinned plugin commits for reproducible installs
├── lazyvim.json            # Enabled LazyVim extras state
├── stylua.toml             # Lua formatter rules (2 spaces, 120 col width)
├── .neoconf.json           # Lua LSP workspace configuration
├── README.md               # Complete setup and keyboard reference
└── lua/
    ├── config/
    │   ├── autocmds.lua    # Custom autocommands
    │   ├── keymaps.lua     # Custom keyboard shortcuts
    │   ├── lazy.lua        # lazy.nvim bootstrap & plugin spec loader
    │   └── options.lua     # Editor options (clipboard, scrolling, UI)
    └── plugins/            # Custom plugin specs and overrides
```

**Core Plugins Included:** `tokyonight.nvim` / `catppuccin` (themes), `snacks.nvim` (picker, explorer, dashboard, terminal, lazygit, notifier), `flash.nvim` (fast jump motion), `blink.cmp` (autocompletion), `nvim-lspconfig` + `mason.nvim` (LSPs), `conform.nvim` (formatting), `nvim-lint` (linting), `nvim-treesitter` + `nvim-treesitter-textobjects` (syntax & structural editing), `gitsigns.nvim` (inline Git), `bufferline.nvim` + `lualine.nvim` (tabs & statusline), `trouble.nvim` (diagnostics), `todo-comments.nvim` (TODO/FIXME finder), `grug-far.nvim` (search & replace), `mini.ai` + `mini.pairs` (text objects & auto-brackets), `persistence.nvim` (sessions), and `which-key.nvim` (shortcut popup).

---

## 4. How to Use — Complete Keyboard & Workflow Reference

* **Leader Key:** `<Space>` — Press `<Space>` and pause briefly at any time to open the **Which-Key** popup showing all available commands.
* **System Clipboard:** `y` (yank) and `p` (paste) automatically sync with the Windows clipboard (`unnamedplus`).

### 4.1 Modes, Files & Sessions
| Shortcut | Mode | Action |
| :--- | :--- | :--- |
| `i` / `a` | Normal | Enter Insert mode before / after cursor |
| `I` / `A` | Normal | Enter Insert mode at beginning / end of line |
| `o` / `O` | Normal | Open new line below / above and enter Insert mode |
| `Esc` | Insert / Visual | Return to Normal mode |
| `v` / `V` / `Ctrl+v` | Normal | Visual mode (character / line / block selection) |
| `Ctrl+s` | Normal / Insert / Visual | Save current file |
| `<Space>fn` | Normal | Create a new file |
| `<Space>qq` | Normal | Quit Neovim |
| `<Space>qs` | Normal | Restore session for current directory (`persistence.nvim`) |
| `<Space>ql` | Normal | Restore last session |

### 4.2 Navigation, Motions & Fast Jumping (`flash.nvim`)
| Shortcut | Mode | Action |
| :--- | :--- | :--- |
| `h` / `j` / `k` / `l` | Normal / Visual | Move Left / Down / Up / Right (wraps visual lines) |
| `w` / `b` / `e` | Normal / Visual | Jump next word start / previous word start / word end |
| `0` / `^` / `$` | Normal / Visual | Jump to start of line / first non-blank character / end of line |
| `gg` / `G` | Normal / Visual | Jump to first line / last line of file |
| `Ctrl+d` / `Ctrl+u` | Normal / Visual | Scroll down / up half a page |
| `Ctrl+f` / `Ctrl+b` | Normal / Visual | Scroll down / up a full page |
| `zz` / `zt` / `zb` | Normal | Center / top-align / bottom-align cursor line on screen |
| `s` + 2 chars | Normal / Visual / Operator | **Flash Jump:** leap directly to any visible match on screen |
| `S` | Normal / Visual / Operator | **Flash Treesitter:** select code blocks/functions visually |
| `%` | Normal / Visual | Jump between matching brackets `()`, `[]`, `{}` |
| `Ctrl+o` / `Ctrl+i` | Normal | Jump backward / forward through cursor jump history |

### 4.3 Search, Find & Replace (`snacks.picker` & `grug-far.nvim`)
| Shortcut | Mode | Action |
| :--- | :--- | :--- |
| `<Space><Space>` or `<Space>ff` | Normal | Find files in project root (`fd`) |
| `<Space>fF` | Normal | Find files in current working directory |
| `<Space>fr` | Normal | Open recent files |
| `<Space>fc` | Normal | Find config files (`C:\projects\nvim-config`) |
| `<Space>/` or `<Space>sg` | Normal | Live grep (search text across all files via `ripgrep`) |
| `<Space>sw` | Normal / Visual | Search word under cursor or visual selection across project |
| `<Space>sb` | Normal | Search lines inside current buffer |
| `<Space>sk` | Normal | Search all active keymaps |
| `<Space>sh` | Normal | Search Neovim help documentation |
| `<Space>sr` | Normal | Project-wide Search & Replace (`grug-far.nvim`) |
| `/` + text + `Enter` | Normal | Search forward in current file (`n` next, `N` previous) |
| `*` / `#` | Normal | Search forward / backward for word under cursor |
| `Esc` | Normal | Clear active search highlight |

### 4.4 File Explorer (`snacks.explorer`)
| Shortcut | Action |
| :--- | :--- |
| `<Space>e` | Toggle file explorer sidebar (project root) |
| `<Space>E` | Toggle file explorer sidebar (current working directory) |
| `Enter` / `l` | Open file or expand folder inside explorer |
| `h` | Collapse folder inside explorer |
| `a` | Create new file or folder (end name with `/` for folder) |
| `r` | Rename file or folder |
| `d` | Delete file or folder (sends to Windows Recycle Bin) |
| `y` / `p` | Copy / Paste file in explorer |

### 4.5 Buffers (Open File Tabs) & Split Windows
| Shortcut | Action |
| :--- | :--- |
| `Shift+H` / `Shift+L` | Switch to previous / next open buffer |
| `[b` / `]b` | Switch to previous / next buffer |
| `<Space>,` or `<Space>fb` | Fuzzy-search and switch open buffers |
| `<Space>bb` or `` <Space>` `` | Switch immediately to previously active buffer |
| `<Space>bd` | Close (delete) current buffer without closing window |
| `<Space>bo` | Close all other buffers except current |
| `<Space>bp` | Pin / unpin current buffer |
| `<Space>\|` | Split window vertically (side-by-side) |
| `<Space>-` | Split window horizontally (top-bottom) |
| `Ctrl+h` / `j` / `k` / `l` | Move focus to Left / Down / Up / Right window |
| `Ctrl+Up` / `Down` / `Left` / `Right` | Resize current split window |
| `<Space>wd` | Close current split window |
| `<Space>wm` | Maximize / restore current split window (Zen zoom) |

### 4.6 Editing, Comments & Text Objects (`mini.ai` & `nvim-treesitter`)
Combine any **Operator** (`d` delete, `c` change, `y` yank, `v` select) with a **Text Object** (`i` inside, `a` around):

| Shortcut | Mode | Action |
| :--- | :--- | :--- |
| `u` / `Ctrl+r` | Normal | Undo / Redo |
| `.` | Normal | Repeat last edit command |
| `gcc` | Normal | Toggle comment on current line (`ts-comments.nvim`) |
| `gc` | Visual | Toggle comment on selected lines |
| `Alt+j` / `Alt+k` | Normal / Insert / Visual | Move current line or selection down / up |
| `<` / `>` | Visual | Indent left / right while keeping selection active |
| `ciw` / `diw` / `yiw` | Normal | Change / Delete / Yank inner word |
| `ci"` / `ci'` / `ci(` / `ci{` / `ci[` | Normal | Change inside quotes or brackets |
| `cif` / `caf` | Normal | Change inside / around function (`treesitter-textobjects`) |
| `cic` / `cac` | Normal | Change inside / around class |
| `cia` / `caa` | Normal | Change inside / around function argument/parameter |

### 4.7 Code Intelligence (LSP), Diagnostics & Formatting
| Shortcut | Mode | Action |
| :--- | :--- | :--- |
| `gd` | Normal | Go to definition |
| `gr` | Normal | Find all references |
| `gI` | Normal | Go to implementation |
| `gy` | Normal | Go to type definition |
| `K` | Normal | Show hover documentation |
| `gK` | Normal | Show function signature help |
| `<Space>cr` | Normal | Rename symbol across entire project |
| `<Space>ca` | Normal / Visual | Show code actions / quick fixes |
| `<Space>cf` | Normal / Visual | Format file or selection (`conform.nvim`) |
| `<Space>cd` | Normal | Show full diagnostic message for current line |
| `]d` / `[d` | Normal | Jump to next / previous diagnostic (error/warning) |
| `]e` / `[e` | Normal | Jump to next / previous error |
| `<Space>xx` | Normal | Toggle project diagnostics panel (`trouble.nvim`) |
| `<Space>cs` | Normal | Toggle document symbols outline (`trouble.nvim`) |
| `<Space>xt` | Normal | List all `TODO` / `FIXME` / `HACK` comments |
| `]t` / `[t` | Normal | Jump to next / previous `TODO` comment |

### 4.8 Git Integration (`gitsigns.nvim` & `lazygit`)
| Shortcut | Action |
| :--- | :--- |
| `<Space>gg` | Open **LazyGit** terminal UI inside Neovim (`q` to exit) |
| `<Space>gf` | Open LazyGit log for current file |
| `<Space>gb` | Show Git blame popup for current line |
| `<Space>gs` | Search modified Git files (`git status` picker) |
| `]h` / `[h` | Jump to next / previous Git change hunk |
| `<Space>ghs` / `<Space>ghr` | Stage / Reset current Git hunk |
| `<Space>ghp` | Preview inline Git diff for current hunk |

### 4.9 UI Toggles, Terminal & Plugin Management
| Shortcut / Command | Action |
| :--- | :--- |
| `Ctrl+/` | Toggle floating terminal at project root (`Ctrl+/` again to hide) |
| `<Space>uw` | Toggle soft word wrap |
| `<Space>ul` | Toggle line numbers |
| `<Space>uL` | Toggle relative line numbers |
| `<Space>us` | Toggle spell checking |
| `<Space>ud` | Toggle inline diagnostics |
| `<Space>un` | Dismiss all notification popups |
| `<Space>l` or `:Lazy` | Open Lazy plugin manager (`U` update, `S` sync, `X` clean) |
| `<Space>x` or `:LazyExtras` | Enable/disable language & tool extras (LaTeX, Python, C++, etc.) |
| `:Mason` | Install/manage LSP servers, formatters, and linters |
| `:LazyHealth` | Run full configuration and dependency health check |

---

## 5. Updating & Backing Up Your Configuration

Whenever you edit files in `C:\projects\nvim-config` or update plugins via `:Lazy update` (which updates `lazy-lock.json`), commit and push to GitHub:

```powershell
cd "C:\projects\nvim-config"
git add -A
git commit -m "Update Neovim configuration"
git push origin main
```