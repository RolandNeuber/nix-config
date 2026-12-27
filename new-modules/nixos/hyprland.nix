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
    ddcutil
  ];
  
  hardware.i2c.enable = true;
  boot.kernelModules = [ "i2c-dev" ];

  # Automatic USB drive mounting
  services.udisks2.enable = true;

  # Optional, hint Electron apps to use Wayland:
  # environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
