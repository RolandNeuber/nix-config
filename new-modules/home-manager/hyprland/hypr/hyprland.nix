{ pkgs, ... }:

{
  home.pointerCursor = {
    gtk.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 16;
  };

  gtk = {
    enable = true;

    theme = {
      name = "Adwaita";
      package = pkgs.gnome-themes-extra;
    };

    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
    };

    font = {
      name = "Noto Sans Medium";
      size = 11;
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      document-font-name = "Noto Sans Medium 11";
      monospace-font-name = "Noto Sans Mono Medium 11";
    };
  };

  programs.kitty.enable = true;

  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;

    # Enable Lua configuration
    configType = "lua";

    # Include the Lua configuration file
    extraConfig = ''
      source = ~/.config/hypr/hyprland.lua
    '';
  };

  # Install the Lua configuration
  xdg.configFile."hypr/hyprland.lua".source =
    ./hyprland.lua;

  # Automatic USB drive mounting
  services.udiskie.enable = true;

  services.playerctld.enable = true;

  # Optional: Electron Wayland support
  # home.sessionVariables.NIXOS_OZONE_WL = "1";
}
