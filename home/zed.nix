{ ... }:
{
  xdg.configFile."zed/settings.json".text = builtins.toJSON {
    tab_size = 4;
    cli_default_open_behavior = "existing_window";
    edit_predictions = { provider = "zed"; };
    show_wrap_guides = true;
    wrap_guides = [ 80 ];
    preferred_line_length = 80;
    cursor_blink = false;
    disable_ai = false;
    project_panel = { dock = "left"; };
    outline_panel = { dock = "left"; };
    collaboration_panel = { dock = "left"; };
    agent = {
      default_profile = "ask";
      default_model = {
        provider = "zed.dev";
        model = "claude-opus-4-7";
        enable_thinking = true;
        effort = "high";
      };
      dock = "right";
      favorite_models = [ ];
      model_parameters = [ ];
    };
    git_panel = { dock = "left"; };
    icon_theme = {
      mode = "light";
      light = "Colored Zed Icons Theme Dark";
      dark = "Colored Zed Icons Theme Dark";
    };
    vim_mode = true;
    base_keymap = "Cursor";
    agent_servers = {
      "codex-acp" = { type = "registry"; };
      cursor = { type = "registry"; };
      "claude-acp" = { type = "registry"; };
    };
    ui_font_family = "JetBrainsMono Nerd Font";
    buffer_font_family = "JetBrainsMono Nerd Font";
    ui_font_size = 18;
    buffer_font_size = 15;
    languages = {
      Go = {
        format_on_save = "on";
        language_servers = [ "gopls" "golangci-lint" ];
        show_edit_predictions = true;
        tab_size = 4;
      };
      Rust = {
        show_edit_predictions = true;
        tab_size = 4;
      };
      Python = {
        format_on_save = "on";
        language_servers = [ "ty" "ruff" ];
        tab_size = 4;
        code_actions_on_format = {
          "source.organizeImports.ruff" = true;
          "source.fixAll.ruff" = true;
        };
      };
      YAML = { tab_size = 2; };
    };
    terminal = {
      shell = { program = "fish"; };
      font_family = "JetBrainsMono Nerd Font";
    };
    session = { trust_all_worktrees = true; };
    theme = {
      mode = "dark";
      light = "Ayu Light";
      dark = "Tokyo Night";
    };
  };

  xdg.configFile."zed/keymap.json".text = builtins.toJSON [
    {
      context = "Editor && (vim_mode == normal || vim_mode == visual) && !VimWaiting && !menu";
      bindings = {
        "space t i" = "editor::ToggleInlayHints";
        "space u w" = "editor::ToggleSoftWrap";
        "space c z" = "workspace::ToggleCenteredLayout";
        "space m p" = "markdown::OpenPreview";
        "space m P" = "markdown::OpenPreviewToTheSide";
        "space f p" = "projects::OpenRecent";
        "space s w" = "pane::DeploySearch";
        "space a c" = "assistant::ToggleFocus";
        "g f" = "editor::OpenExcerpts";
      };
    }
    {
      context = "Editor && vim_mode == normal && !VimWaiting && !menu";
      bindings = {
        "ctrl-h" = "workspace::ActivatePaneLeft";
        "ctrl-l" = "workspace::ActivatePaneRight";
        "ctrl-k" = "workspace::ActivatePaneUp";
        "ctrl-j" = "workspace::ActivatePaneDown";
        "space c a" = "editor::ToggleCodeActions";
        "space ." = "editor::ToggleCodeActions";
        "space c r" = "editor::Rename";
        "g d" = "editor::GoToDefinition";
        "g D" = "editor::GoToDefinitionSplit";
        "g i" = "editor::GoToImplementation";
        "g I" = "editor::GoToImplementationSplit";
        "g t" = "editor::GoToTypeDefinition";
        "g T" = "editor::GoToTypeDefinitionSplit";
        "g r" = "editor::FindAllReferences";
        "] d" = "editor::GoToDiagnostic";
        "[ d" = "editor::GoToPreviousDiagnostic";
        "] e" = "editor::GoToDiagnostic";
        "[ e" = "editor::GoToPreviousDiagnostic";
        "s s" = "outline::Toggle";
        "s S" = "project_symbols::Toggle";
        "space x x" = "diagnostics::Deploy";
        "] h" = "editor::GoToHunk";
        "[ h" = "editor::GoToPreviousHunk";
        "shift-h" = "pane::ActivatePreviousItem";
        "shift-l" = "pane::ActivateNextItem";
        "shift-q" = "pane::CloseActiveItem";
        "space b d" = "pane::CloseActiveItem";
        "space q" = "pane::CloseActiveItem";
        "ctrl-w" = "pane::CloseActiveItem";
        "space b o" = "pane::CloseInactiveItems";
        "ctrl-s" = "workspace::Save";
        "space space" = "file_finder::Toggle";
        "space /" = "pane::DeploySearch";
        "space e" = "pane::RevealInProjectPanel";
      };
    }
    {
      context = "EmptyPane || SharedScreen";
      bindings = {
        "space space" = "file_finder::Toggle";
        "space f p" = "projects::OpenRecent";
      };
    }
    {
      context = "Editor && vim_mode == visual && !VimWaiting && !menu";
      bindings = {
        "g c" = "editor::ToggleComments";
      };
    }
    {
      context = "Editor && vim_mode == insert && !menu";
      bindings = {
        "j j" = "vim::NormalBefore";
      };
    }
    {
      context = "Editor && vim_operator == c";
      bindings = {
        "c" = "vim::CurrentLine";
        "r" = "editor::Rename";
      };
    }
    {
      context = "Editor && vim_operator == c";
      bindings = {
        "c" = "vim::CurrentLine";
        "a" = "editor::ToggleCodeActions";
      };
    }
    {
      context = "Workspace";
      bindings = {
        "ctrl-\\" = "terminal_panel::ToggleFocus";
      };
    }
    {
      context = "Terminal";
      bindings = {
        "ctrl-h" = "workspace::ActivatePaneLeft";
        "ctrl-l" = "workspace::ActivatePaneRight";
        "ctrl-k" = "workspace::ActivatePaneUp";
        "ctrl-j" = "workspace::ActivatePaneDown";
      };
    }
    {
      context = "ProjectPanel && not_editing";
      bindings = {
        "a" = "project_panel::NewFile";
        "A" = "project_panel::NewDirectory";
        "r" = "project_panel::Rename";
        "d" = "project_panel::Delete";
        "x" = "project_panel::Cut";
        "c" = "project_panel::Copy";
        "p" = "project_panel::Paste";
        "q" = "workspace::ToggleRightDock";
        "space e" = "workspace::ToggleRightDock";
        "ctrl-h" = "workspace::ActivatePaneLeft";
        "ctrl-l" = "workspace::ActivatePaneRight";
        "ctrl-k" = "workspace::ActivatePaneUp";
        "ctrl-j" = "workspace::ActivatePaneDown";
      };
    }
    {
      context = "Dock";
      bindings = {
        "ctrl-w h" = "workspace::ActivatePaneLeft";
        "ctrl-w l" = "workspace::ActivatePaneRight";
        "ctrl-w k" = "workspace::ActivatePaneUp";
        "ctrl-w j" = "workspace::ActivatePaneDown";
      };
    }
    {
      context = "Workspace";
      bindings = {
        "cmd-b" = "workspace::ToggleRightDock";
      };
    }
    {
      context = "EmptyPane || SharedScreen || vim_mode == normal";
      bindings = {
        "space r t" = [ "editor::SpawnNearestTask" { reveal = "no_focus"; } ];
      };
    }
    {
      context = "vim_mode == normal || vim_mode == visual";
      bindings = {
        "s" = [ "vim::PushSneak" { } ];
        "S" = [ "vim::PushSneakBackward" { } ];
      };
    }
  ];
}
