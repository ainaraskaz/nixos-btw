{ config, pkgs, ... }:
{

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    extraLuaConfig = ''
      vim.g.mapleader = " "
      vim.g.localleader = " "

      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.tabstop = 2
      vim.opt.wrap = false
      vim.opt.shiftwidth = 2
      vim.opt.expandtab = true
      vim.opt.termguicolors = true
      vim.opt.cursorline = true
      vim.opt.scrolloff = 999
      vim.opt.clipboard = "unnamedplus"
      vim.opt.cmdheight = 0
      vim.opt.laststatus = 3

      vim.cmd("colorscheme moonfly")
      vim.cmd[[set completeopt+=menuone,noselect,popup]]

      vim.lsp.config('*', {
          capabilities = {
          textDocument = {
            semanticTokens = {
              multilineTokenSupport = true,
            }
          }
        }
      })    
      vim.lsp.enable({'clangd', 'nil_ls', 'gopls'})

      require("oil").setup()
      require("mini.pairs").setup()
      require("mini.surround").setup()
      require("blink.cmp").setup();

      vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
      vim.keymap.set("n", "<S-l>" , "<Cmd>BufferLineCycleNext<CR>", { desc = "Next bar to the left" })
      vim.keymap.set("n", "<S-h>" , "<Cmd>BufferLineCyclePrev<CR>", { desc = "Next bar to the right" })
      vim.keymap.set("n", "<leader>bl" , "<Cmd>BufferLineCloseRight<CR>", { desc = "Close bar to the right" })
      vim.keymap.set("n", "<leader>bh" , "<Cmd>BufferLineCloseLeft<CR>", { desc = "Close bar to the left" })
      vim.keymap.set("n", "<leader>f", vim.lsp.buf.format)
    '';
    plugins = with pkgs.vimPlugins; [
      vim-nix
      vim-moonfly-colors
      blink-cmp
      mini-pairs
      mini-surround
      oil-nvim
      nvim-web-devicons
      nvim-lspconfig
      friendly-snippets
      {
        plugin = fzf-lua;
        type = "lua";
        config = ''
          require("fzf-lua").setup()
        '';
      }
      {
        plugin = nvim-ts-autotag;
        type = "lua";
        config = ''
          require("nvim-ts-autotag").setup()
        '';
      }
      {
        plugin = luasnip;
        type = "lua";
        config = ''
          require("luasnip.loaders.from_vscode").lazy_load()
        '';
      }
      {
        plugin = lualine-nvim;
        type = "lua";
        config = ''
          require('lualine').setup()
        '';
      }
      {
        plugin = bufferline-nvim;
        type = "lua";
        config = ''
          require("bufferline").setup({
            options = {
              always_show_bufferline = false
            }
          })
        '';
      }
      {
        plugin = nvim-treesitter.withAllGrammars;
        type = "lua";
        config = ''
          require("nvim-treesitter.configs").setup({
            highlights = {
              enable = true
            },
            indent = {
              enable = true
            },
          })
        '';
      }

    ];
    extraPackages = with pkgs; [
      wl-clipboard
      nil
      ripgrep
      fzf
      fd
      clang-tools
    ];

  };
}
