-- === 1. Leader Key (Matches <space> in Vimium C) ===
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- === 2. Core Editor Options ===
vim.opt.number = true              -- Show current line number
vim.opt.relativenumber = true      -- Relative numbers for fast j/k jumps
vim.opt.clipboard = "unnamedplus"  -- Sync y/p directly with Windows clipboard
vim.opt.ignorecase = true          -- Case-insensitive search with /
vim.opt.smartcase = true           -- Case-sensitive if search has capitals
vim.opt.scrolloff = 8              -- Keep 8 lines visible above/below cursor
vim.opt.splitright = true          -- Open vertical splits to the right
vim.opt.termguicolors = true       -- Enable 24-bit colors in Windows Terminal
vim.opt.tabstop = 2                -- 2 spaces per tab
vim.opt.shiftwidth = 2             -- 2 spaces per indent
vim.opt.expandtab = true           -- Convert tabs to spaces

-- === 3. Bootstrap Plugin Manager (lazy.nvim) ===
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- Colorscheme
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("tokyonight-night")
    end,
  },
  -- Sidebar File Explorer (Space + e)
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
    },
  },
  -- Fuzzy Finder (Space + o for files, Space + / for text in file)
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
  },
  -- Quick Commenting (gcc to toggle comment on current line)
  {
    "numToStr/Comment.nvim",
    opts = {},
  },
})

-- === 4. Keymaps (Aligned with Vimium C — Zero Ctrl/Alt Overrides) ===
local map = vim.keymap.set

-- Easy Esc & Smooth Half-Page Scrolling
map("i", "jk", "<Esc>", { desc = "Exit insert mode" })
map("n", "J", "<C-d>zz", { desc = "Scroll half-page down and center" })
map("n", "K", "<C-u>zz", { desc = "Scroll half-page up and center" })

-- Buffer / Tab Navigation
map("n", "H", "<cmd>bprevious<cr>", { desc = "Previous open file" })
map("n", "L", "<cmd>bnext<cr>", { desc = "Next open file" })
map("n", ",", "<cmd>b#<cr>", { desc = "Jump to previously visited file" })
map("n", "g0", "<cmd>bfirst<cr>", { desc = "Go to first open file" })
map("n", "g$", "<cmd>blast<cr>", { desc = "Go to last open file" })

-- Redo without Ctrl+r
map("n", "U", "<C-r>", { desc = "Redo" })

-- Visual Mode Helpers
map("v", "<", "<gv", { desc = "Indent left and keep selection" })
map("v", ">", ">gv", { desc = "Indent right and keep selection" })
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selected lines down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selected lines up" })

-- Space Leader Menu
map("n", "<leader>s", "<cmd>w<cr>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit window" })
map("n", "<leader>d", "<cmd>bdelete<cr>", { desc = "Close current file" })
map("n", "<leader>x", "<cmd>%bd|e#|bd#<cr>", { desc = "Close other open files" })
map("n", "<leader>v", "<cmd>vsplit<cr>", { desc = "Split screen vertically" })
map("n", "<leader>w", "<C-w>w", { desc = "Switch between split windows" })
map("n", "<leader>n", "<cmd>enew<cr>", { desc = "Create new empty file" })
map("n", "<leader>h", "<cmd>nohlsearch<cr>", { desc = "Clear search highlights" })
map("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle sidebar file explorer" })
map("n", "<leader>o", "<cmd>Telescope find_files<cr>", { desc = "Fuzzy find files" })
map("n", "<leader>/", "<cmd>Telescope current_buffer_fuzzy_find<cr>", { desc = "Search text in current file" })
