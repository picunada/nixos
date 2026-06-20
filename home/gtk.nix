{ ... }:
{
  gtk.gtk4.extraCss = ''
    menu,
    .context-menu,
    popover > contents {
      background-color: alpha(@theme_bg_color, 0.72);
      border: 1px solid alpha(@borders, 0.25);
      box-shadow: 0 8px 32px alpha(black, 0.5);
    }

    menu > menuitem:hover,
    .context-menu > menuitem:hover {
      background-color: alpha(@theme_selected_bg_color, 0.55);
    }
  '';

  gtk.gtk3.extraCss = ''
    .menu,
    .context-menu {
      background-color: alpha(@theme_bg_color, 0.72);
      border: 1px solid alpha(@borders, 0.25);
      box-shadow: 0 8px 32px alpha(black, 0.5);
    }

    .menu .menuitem:hover,
    .context-menu .menuitem:hover {
      background-color: alpha(@theme_selected_bg_color, 0.55);
    }
  '';
}
