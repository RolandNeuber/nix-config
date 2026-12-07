{ pkgs, ... }:
{
  programs.hyprland.enable = true;
  programs.hyprland.withUWSM = true;
  programs.hyprland.xwayland.enable = true;
  services.displayManager.gdm = {
    enable = true;
  };
  services.displayManager.autoLogin = {
    enable = true;
    user = "roland";
  };
  services.displayManager.defaultSession = "hyprland";

  environment.systemPackages = with pkgs; [
    kitty
  ];

  # Optional, hint Electron apps to use Wayland:
  # environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
