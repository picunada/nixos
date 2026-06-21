{ pkgs, ... }:
  {
    home.packages = with pkgs; [
      eza
      lazygit
      lazydocker
    ];

    programs.starship.enable = true;
    programs.zoxide.enable = true;

    programs.mise = {
      enable = true;
      enableFishIntegration = true;
    };

    programs.fish = {
      enable = true;

      shellInit = ''
        # Cargo/Rust
        if test -f $HOME/.cargo/env.fish
          source $HOME/.cargo/env.fish
        end

        # pnpm
        set -gx PNPM_HOME "$HOME/.local/share/pnpm"
        fish_add_path $PNPM_HOME

        # bun
        set -gx BUN_INSTALL "$HOME/.bun"
        fish_add_path "$BUN_INSTALL/bin"

        set -gx PATH "$HOME/.local/bin" $PATH
      '';

      interactiveShellInit = ''
        set -g fish_greeting

        # Starship with transient prompt (skip in Linux console)
        if test "$TERM" != linux
          function starship_transient_prompt_func
            starship module character
          end
          starship init fish | source
          enable_transience
          zoxide init fish | source
          alias ls 'eza --icons'
        end

        # Noctalia terminal color sequences
        if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
          cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
        end

        # Fish colors
        set -g fish_color_autosuggestion '555' 'brblack'
        set -g fish_color_cancel '-r'
        set -g fish_color_command blue
        set -g fish_color_comment red
        set -g fish_color_cwd green
        set -g fish_color_cwd_root red
        set -g fish_color_end green
        set -g fish_color_error brred
        set -g fish_color_escape brcyan
        set -g fish_color_history_current '--bold'
        set -g fish_color_host normal
        set -g fish_color_host_remote yellow
        set -g fish_color_normal normal
        set -g fish_color_operator brcyan
        set -g fish_color_param cyan
        set -g fish_color_quote yellow
        set -g fish_color_redirection 'cyan' '--bold'
        set -g fish_color_search_match '--background=111'
        set -g fish_color_selection 'white' '--bold' '--background=brblack'
        set -g fish_color_status red
        set -g fish_color_user brgreen
        set -g fish_color_valid_path '--underline'
        set -g fish_pager_color_completion normal
        set -g fish_pager_color_description 'B3A06D' 'yellow' '-i'
        set -g fish_pager_color_prefix 'cyan' '--bold' '--underline'
        set -g fish_pager_color_progress 'brwhite' '--background=cyan'
        set -g fish_pager_color_selected_background '-r'
      '';

      shellAliases = {
        clear   = "printf '\\033[2J\\033[3J\\033[1;1H'";
        celar   = "printf '\\033[2J\\033[3J\\033[1;1H'";
        claer   = "printf '\\033[2J\\033[3J\\033[1;1H'";
        lzg     = "lazygit";
        lzd     = "lazydocker";
        c       = "claude";
        cc      = "claude -c";
        cr      = "claude --resume";
        rebuild = "sudo nixos-rebuild switch --flake ~/nixos#goku";
      };
    };
  }
