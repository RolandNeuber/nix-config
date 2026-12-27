{ lib, ... }:
{
  # Define custom configuration options
  # Accessible by importing "config" with { config, ... }: at the top of the file
  # Use the options like this "custom.username", not as "config.options.custom.username"
  options.custom = {
    username = lib.mkOption {
      type = lib.types.str;
      description = "The username of the linux user.";
    };
    homeDir = lib.mkOption {
      type = lib.types.str;
      description = "The absolute home directory path of the user.";
    };
    userDesc = lib.mkOption {
      type = lib.types.str;
      description = "The long version of the linux username, usually your actual name.";
    };
    email = lib.mkOption {
      type = lib.types.str;
      description = "The email address of the user.";
    };
    flakeLocation = lib.mkOption {
      type = lib.types.str;
      description = "The absolute path of the flake used in the configuration.";
    };
    shell = lib.mkOption {
      type = lib.types.enum [
        "zsh"
        "nushell"
        "bash"
      ];
      default = "zsh";
      description = "The terminal shell used.";
    };

    desktopEnvironment = lib.mkOption {
      type = lib.types.nullOr (lib.types.enum [
        "cinnamon"
        "hyprland"
      ]);
      default = null;
      description = "The desktop environment used on the system. None by default.";
    };
  };
}