{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ripgrep
    fd
    lua-language-server
    nil
    stylua
    nixpkgs-fmt
    statix
    wl-clipboard
    tree-sitter
  ];

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    plugins = with pkgs.vimPlugins; [ lazy-nvim ];
  };

  xdg.configFile = {
    "nvim/init.lua".text = ''
      require("config.lazy")
    '';

    "nvim/lua/config/lazy.lua".text = ''
      require("lazy").setup({
        spec = {
          { "LazyVim/LazyVim", import = "lazyvim.plugins" },
          { import = "plugins" },
        },
        defaults = {
          lazy = false,
          version = false,
        },
        install = { colorscheme = { "tokyonight", "habamax" } },
        checker = {
          enabled = true,
          notify = false,
        },
        performance = {
          reset_packpath = false,
          rtp = {
            reset = false,
            disabled_plugins = {
              "gzip",
              "tarPlugin",
              "tohtml",
              "tutor",
              "zipPlugin",
            },
          },
        },
      })
    '';

    "nvim/lua/config/options.lua".text = "";
    "nvim/lua/config/keymaps.lua".text = "";
    "nvim/lua/config/autocmds.lua".text = "";
    "nvim/lua/plugins/init.lua".text = ''
      return {
        {
          "folke/tokyonight.nvim",
          opts = { transparent = true },
        },

        -- Tools are managed by Nix, not Mason
        { "williamboman/mason.nvim",                    enabled = false },
        { "williamboman/mason-lspconfig.nvim",          enabled = false },
        { "WhoIsSethDaniel/mason-tool-installer.nvim",  enabled = false },

        -- Nix: LSP (nil_ls) + formatter (nixpkgs-fmt)
        { import = "lazyvim.plugins.extras.lang.nix" },

        -- Nix: lint on save via statix
        {
          "mfussenegger/nvim-lint",
          opts = {
            linters_by_ft = {
              nix = { "statix" },
            },
          },
        },
      }
    '';
  };
}
