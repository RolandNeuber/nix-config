{ pkgs, ... }:
{
  # https://wiki.nixos.org/wiki/Fcitx5
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [ 
      # fcitx5-mozc
      fcitx5-mozc-ut
      fcitx5-gtk 
    ];
  };

  # i18n.inputMethod.fcitx5.settings.inputMethod = {
  #   GroupOrder."0" = "Default";

  #   "Groups/0" = {
  #     Name = "Default";
  #     "Default Layout" = "de";
  #     DefaultIM = "keyboard-de";
  #   };

  #   "Groups/0/Items/0".Name = "keyboard-de";
  #   "Groups/0/Items/1".Name = "mozc";
  # };

  # i18n.inputMethod.fcitx5.settings.globalOptions = {
  #   Hotkey = {
  #     EnumerateWithTriggerKeys = true;
  #     EnumerateSkipFirst = false;
  #   };

  #   "Hotkey/TriggerKeys"."0" = "Control+space";

  #   # Without "Active By Default" set to True, fcitx5 needs to be
  #   # manually activated by pressing the hotkey etc. after the initial launch
  #   Behavior.ActiveByDefault = true;
  # };

  # # Local config at ~/.config/fcitx5 needs to be ignored using the following option if you're using NixOS to manage fcitx5's config. If you're using home-manager, it ALSO has this toggle. Do not use it in those circumstances!
  # i18n.inputMethod.fcitx5.ignoreUserConfig = true;
}