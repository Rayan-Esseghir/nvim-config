# Neovim Configuration (`nvim-config`)

A fast, minimal **Neovim** configuration tailored for **Windows 11** and designed to mirror custom **Vimium C** muscle memory—keeping **zero `Ctrl` or `Alt` overrides** so native terminal, browser, and window-manager (`whkdrc` / Komorebi) shortcuts never collide.

## Highlights
- **Zero `Ctrl` / `Alt` overrides:** Uses `<space>` as the leader key and single/shifted home-row keys (`H`, `L`, `J`, `K`, `U`) instead of `Ctrl` combos.
- **Vimium C muscle memory:** Shares identical buffer/tab switching (`H`/`L`, `,`, `g0`/`g$`), half-page scrolling (`J`/`K`), and `<space>` leader habits across Chrome and the terminal.
- **Fast `jk` mode switching:** Exit Insert Mode from the home row with `jk` instead of reaching for `Esc`.
- **Lightweight plugin stack (`lazy.nvim`):**
  - **[tokyonight.nvim](https://github.com/folke/tokyonight.nvim)** — Clean dark colorscheme (`tokyonight-night`).
  - **[neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)** — Sidebar file explorer (`<space>e`).
  - **[telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)** — Fuzzy file finder (`<space>o`) and in-file text search (`<space>/`).
  - **[Comment.nvim](https://github.com/numToStr/Comment.nvim)** — Toggle line/block comments (`gcc` / `gc`).

---

## Key Mappings

### Navigation & Scrolling
| Key | Mode | Action |
| :--- | :--- | :--- |
| `h` / `j` / `k` / `l` | Normal | Move cursor left / down / up / right |
| `J` / `K` | Normal | Scroll half-page down / up and center cursor |
| `H` / `L` | Normal | Previous / Next open file (buffer) |
| `,` | Normal | Jump to previously visited file |
| `g0` / `g$` | Normal | Go to first / last open file |

### Editing & Mode Switching
| Key | Mode | Action |
| :--- | :--- | :--- |
| `i` | Normal | Enter Insert Mode |
| `jk` | Insert | Exit Insert Mode (`Esc`) |
| `u` / `U` | Normal | Undo / Redo |
| `gcc` | Normal | Toggle comment on current line |
| `<` / `>` | Visual | Indent left / right and keep selection |
| `J` / `K` | Visual | Move selected lines down / up |

### `Space` Leader Menu
| Key | Action |
| :--- | :--- |
| `<space>e` | Toggle sidebar file explorer (`Neo-tree`) |
| `<space>o` | Fuzzy find files (`Telescope`) |
| `<space>/` | Fuzzy search text inside current file |
| `<space>s` | Save current file |
| `<space>q` | Quit current window |
| `<space>d` | Close current file (buffer) |
| `<space>x` | Close all other open files |
| `<space>v` | Split screen vertically |
| `<space>w` | Switch between split windows |
| `<space>n` | Create a new empty file |
| `<space>h` | Clear search highlights |

---

## Installation (Windows 11)

1. **Prerequisites:** Install [Neovim](https://neovim.io/) and [Git](https://git-scm.com/).
2. **Clone into Neovim's Windows config directory:**
   ```powershell
   git clone https://github.com/Rayan-Esseghir/nvim-config.git "$env:LOCALAPPDATA\nvim"
   ```
3. **Launch Neovim:**
   ```powershell
   nvim
   ```
   `lazy.nvim` will automatically bootstrap and install all plugins on first launch.

---

## Related Setup
- **[Custom Vimium C Configuration](https://github.com/Rayan-Esseghir/-Custom-Vimium-C-configuration)** — Matching Chrome keybindings for seamless browser-to-editor muscle memory.