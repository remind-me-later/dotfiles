{ pkgs, ... }:

{
  imports = [ ../modules/rice/home.nix ];

  home.username = "maurizio";
  home.homeDirectory = "/home/maurizio";

  # Plain packages, no home-manager module needed
  home.packages = [
    pkgs.microfetch
  ];

  programs.gh = {
    enable = true;
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    initLua = ''
                  -- :find searches the whole tree under the cwd (:find foo<Tab>)
                  vim.opt.path:append("**")
                  -- netrw (:Ex, :Lex side panel): tree view, no help banner
                  vim.g.netrw_banner = 0
                  vim.g.netrw_liststyle = 3

      	vim.keymap.set('n', '<C-r>', '<Plug>NetrwRefresh', { silent = true })
              -- switch between windows with ctrl
              vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to left window' })
              vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to lower window' })
              vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to upper window' })
              vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to right window' })
    '';
    # LSP: servers come from each project's devShell (direnv), not from here;
    # where one isn't on PATH nothing starts. Check with :checkhealth vim.lsp
    # Keys: K hover, grn rename, gra actions, grr refs, ]d/[d diagnostics
    plugins = with pkgs.vimPlugins; [
      {
        plugin = nvim-lspconfig; # only the server configs (lsp/*.lua)
        type = "lua";
        config = ''
          vim.lsp.enable({ "clangd", "rust_analyzer" })
          -- built-in completion, popping up as you type
          vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(ev)
              vim.lsp.completion.enable(true, ev.data.client_id, ev.buf, { autotrigger = true })
            end,
          })
        '';
      }
      {
        # runs `lake serve` from the project, plus the infoview and \to -> →
        plugin = lean-nvim;
        type = "lua";
        config = ''
          require("lean").setup({ mappings = true })
        '';
      }
    ];
  };

  programs.firefox = {
    enable = true;
    # the existing profile (look in modules/rice/home.nix)
    profiles.default = {
      path = "fmoz1v8i.default";
      isDefault = true;
    };
    # Enterprise policies (see about:policies). Extensions come from
    # addons.mozilla.org and update themselves; removing one here uninstalls it.
    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DontCheckDefaultBrowser = true;
      FirefoxHome = {
        SponsoredTopSites = false;
        SponsoredPocket = false;
      };
      FirefoxSuggest = {
        SponsoredSuggestions = false;
        ImproveSuggest = false;
      };
      UserMessaging = {
        ExtensionRecommendations = false;
        FeatureRecommendations = false;
        MoreFromMozilla = false;
        SkipOnboarding = true;
      };
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
          private_browsing = true;
        };
      };
    };
  };

  # Default apps (~/.config/mimeapps.list, now read-only)
  xdg.mimeApps = {
    enable = true;
    defaultApplications =
      let
        firefox = "firefox.desktop";
      in
      {
        "x-scheme-handler/http" = firefox;
        "x-scheme-handler/https" = firefox;
        "text/html" = firefox;
        "application/xhtml+xml" = firefox;
        "application/pdf" = firefox;
        # written by claude-code into ~/.local/share/applications, for login links
        "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
      };
  };

  programs.claude-code = {
    enable = true;
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Ricardo Maurizio Paul";
        email = "memaurifu14@gmail.com";
      };
      init.defaultBranch = "main";
      pull.rebase = true;
    };
  };

  programs.htop = {
    enable = true;
  };

  programs.tmux = {
    enable = true;
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.home-manager.enable = true;
  home.stateVersion = "26.05";
}
