-- Neovim minimal configuration script
-- Functionality :
-- * Syntax highlithing
-- * highlight TODO in comments
-- * autocompletion with single TAB press
-- * TODO: Disable autocomplete and heavy plugin based on env variable
-- * cool color scheme
-- * show which mode we are in
-- * Language support : bash, tcl, python, systemverilog, VHDL, C/C++ : missing TCL
-- * clipboard synchronization between OS and nvim
-- * Launch nvim in a floating window ?

-- General options
-- ENABLE_EXTRAS_ONLINE : plugins that are nice to have and require internet connection
local ENABLE_EXTRAS_ONLINE = true
-- ENABLE_LSP : enable all LSP-related features
local ENABLE_LSP = true

-- Plugin management
if (ENABLE_EXTRAS_ONLINE) then
    vim.pack.add({
        { src = "https://github.com/joshdick/onedark.vim" },
    })
end
-- Visual settings
if (ENABLE_EXTRAS_ONLINE) then
    vim.cmd.colorscheme("onedark")
else
    vim.cmd.colorscheme("koehler") -- set colorscheme based on theme provided by default
end
vim.opt.termguicolors = true       -- enable 24-bit colors if available from the terminal
vim.opt.number = true              -- add line numbers
vim.opt.cursorline = true          -- set a visual help for which line is selected
vim.opt.wrap = false               -- line wrapping disabled
vim.opt.scrolloff = 10             --  keep 10 lines from the border of the window
vim.opt.sidescrolloff = 5          -- keep 5 characters from the side of the screen
vim.opt.signcolumn = 'yes'         -- Keep signcolumn on by default

-- Mouse and clipboards
vim.o.mouse = 'a' -- Enable mouse support in all modes
-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.schedule(function()
    vim.opt.clipboard = 'unnamedplus'
end)

-- indentation
vim.opt.tabstop = 4        -- number of columns occupied by a tab
vim.opt.shiftwidth = 4     -- width for autoindents
vim.opt.softtabstop = 4    -- see multiple spaces as tabstops so <BS> does the right thing
vim.opt.expandtab = true   -- converts tabs to white space
vim.opt.autoindent = true  -- indent a new line the same amount as the line just typed
vim.opt.smartindent = true -- smart auto-indenting

-- Search
vim.opt.ignorecase = true -- case insensitive
vim.opt.smartcase = true  -- when searching, make it case sensitive if using caps
vim.opt.hlsearch = true   -- highlight search
vim.opt.incsearch = true  -- incremental search
vim.opt.showmatch = true  -- show matching

-- Text manipulation
vim.opt.backspace = "indent,eol,start" -- improve backspace behavior
vim.opt.iskeyword:append("-")          -- treat the - character as part of a word
vim.opt.encoding = "UTF-8"

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Custom functions
-- Copy Full File-Path
vim.keymap.set("n", "<leader>pa", function()
    local path = vim.fn.expand("%:p")
    vim.fn.setreg("+", path)
    print("file:", path)
end)

-- Status line
-- Mode indicators with Nerd Font icons

-- File type with Nerd Font icon
local function file_type()
    local ft = vim.bo.filetype
    local icons = {
        lua = "\u{e620} ",        -- nf-dev-lua
        python = "\u{e73c} ",     -- nf-dev-python
        javascript = "\u{e74e} ", -- nf-dev-javascript
        typescript = "\u{e628} ", -- nf-dev-typescript
        javascriptreact = "\u{e7ba} ",
        typescriptreact = "\u{e7ba} ",
        html = "\u{e736} ",     -- nf-dev-html5
        css = "\u{e749} ",      -- nf-dev-css3
        scss = "\u{e749} ",
        json = "\u{e60b} ",     -- nf-dev-json
        markdown = "\u{e73e} ", -- nf-dev-markdown
        vim = "\u{e62b} ",      -- nf-dev-vim
        sh = "\u{f489} ",       -- nf-oct-terminal
        bash = "\u{f489} ",
        zsh = "\u{f489} ",
        rust = "\u{e7a8} ",  -- nf-dev-rust
        go = "\u{e724} ",    -- nf-dev-go
        c = "\u{e61e} ",     -- nf-dev-c
        cpp = "\u{e61d} ",   -- nf-dev-cplusplus
        java = "\u{e738} ",  -- nf-dev-java
        php = "\u{e73d} ",   -- nf-dev-php
        ruby = "\u{e739} ",  -- nf-dev-ruby
        swift = "\u{e755} ", -- nf-dev-swift
        kotlin = "\u{e634} ",
        dart = "\u{e798} ",
        elixir = "\u{e62d} ",
        haskell = "\u{e777} ",
        sql = "\u{e706} ",
        yaml = "\u{f481} ",
        toml = "\u{e615} ",
        xml = "\u{f05c} ",
        dockerfile = "\u{f308} ", -- nf-linux-docker
        gitcommit = "\u{f418} ",  -- nf-oct-git_commit
        gitconfig = "\u{f1d3} ",  -- nf-fa-git
        vue = "\u{fd42} ",        -- nf-md-vuejs
        svelte = "\u{e697} ",
        astro = "\u{e628} ",
    }

    if ft == "" then
        return " \u{f15b} " -- nf-fa-file_o
    end

    return (icons[ft] or " \u{f15b} " .. ft)
end

local function mode_icon()
    local mode = vim.fn.mode()
    local modes = {
        n = " \u{f040} NORMAL",                        -- nf-fa-pencil
        i = " \u{f303} INSERT",                        -- nf-linux-vim
        v = " \u{f06e} VISUAL",                        -- nf-fa-eye
        V = " \u{f06e} V-LINE",
        ["\22"] = " \u{f06e} V-BLOCK",                 -- Ctrl-V
        c = " \u{f120} COMMAND",                       -- nf-fa-terminal
        s = " \u{f0c5} SELECT",                        -- nf-fa-files_o
        S = " \u{f0c5} S-LINE",
        ["\19"] = " \u{f0c5} S-BLOCK",                 -- Ctrl-S
        R = " \u{f044} REPLACE",                       -- nf-fa-edit
        r = " \u{f044} REPLACE",
        ["!"] = " \u{f489} SHELL",                     -- nf-oct-terminal
        t = " \u{f120} TERMINAL"                       -- nf-fa-terminal
    }
    return modes[mode] or " \u{f059} " .. mode:upper() -- nf-fa-question_circle
end

_G.mode_icon = mode_icon
_G.file_type = file_type

vim.cmd([[
  highlight StatusLineBold gui=bold cterm=bold
]])

-- Function to change statusline based on window focus
local function setup_dynamic_statusline()
    vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
        callback = function()
            vim.opt_local.statusline = table.concat {
                "  ",
                "%#StatusLineBold#",
                "%{v:lua.mode_icon()}",
                "%#StatusLine#",
                " \u{e0b1} %f %h%m%r",  -- nf-pl-left_hard_divider
                "%{v:lua.file_type()}",
                "%=",                   -- Right-align everything after this
                " \u{f017} %l:%c  %P ", -- nf-fa-clock_o for line/col
            }
        end
    })
    vim.api.nvim_set_hl(0, "StatusLineBold", { bold = true })

    vim.api.nvim_create_autocmd({ "WinLeave", "BufLeave" }, {
        callback = function()
            vim.opt_local.statusline = "  %f %h%m%r \u{e0b1} %{v:lua.file_type()} %=  %l:%c   %P "
        end
    })
end

setup_dynamic_statusline()

-- ripgrep integration
vim.opt.grepprg =
    "rg --vimgrep --smart-case --hidden " ..
    "--glob '!node_modules' " ..
    "--glob '!.git' " ..
    "--glob '!dist' " ..
    "--glob '!build'"
vim.keymap.set("n", "<leader>g", function()
    vim.cmd("silent grep! " .. vim.fn.input("Grep > "))
    vim.cmd("copen")
end)

-- Let find search look into subdirectories
vim.opt.path:append("**")
vim.opt.wildignore:append({
    "*/node_modules/*",
    "*/dist/*",
    "*/build/*",
    "*/target/*",
    "*/.git/*",
})

-- autocompletion
vim.opt.wildmenu = true -- command-line completion
vim.opt.wildmode = "longest:full,full"

vim.o.pumheight = 7
-- Enable the wanted LSP
if (ENABLE_LSP) then
    vim.lsp.enable('clangd')
    vim.lsp.enable('pylsp')
    vim.lsp.enable('rust_analyzer')
    vim.lsp.enable('verible')
    vim.lsp.enable('ghdl_ls')
    vim.lsp.enable('bashls')
    vim.lsp.enable('lua_ls')
    vim.o.winborder = "rounded"

    -- Formatting
    vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format)
    -- Help on hover
    vim.keymap.set('n', '<leader>h', vim.lsp.buf.hover)

    vim.diagnostic.config({ virtual_text = true })
    -- enable autocompletion from LSP sources
    vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(ev)
            local client = vim.lsp.get_client_by_id(ev.data.client_id)
            if client:supports_method('textDocument/completion') then
                vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
            end
        end,
    })
    -- Insert mode autocomplete
    vim.o.autocomplete = true

    -- Sources:
    --   . = current buffer
    --   w = other windows
    --   b = other listed buffers
    --   o = LSP omnifunc
    vim.opt.complete = { ".", "w", "b", "o" }
    -- delay the autocomplete trigger
    vim.opt.autocompletedelay = 200
    vim.o.completeopt = 'popup,menuone,preinsert'
end

vim.keymap.set("i", "<Tab>", function()
    if vim.fn.pumvisible() == 1 then
        return "<C-y>"
    end
    return "<Tab>"
end, { expr = true })

-- Highlight TODO keyword
vim.api.nvim_create_autocmd("FileType", {
    callback = function()
        vim.cmd([[syntax match Todo /\<TODO\>/ containedin=Comment]])
    end,
})
vim.api.nvim_set_hl(0, "Todo", {
    fg = "#E5C07B",
    bg = "#3E4452",
    bold = true,
    underline = true,
})
