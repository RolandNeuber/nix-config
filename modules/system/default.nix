{ ... }:
{
  imports = [
    ./auto-optimization.nix
    ./auto-garbage-collection.nix
    #./auto-update.nix
    ./grub.nix
    ./localization_de.nix
    ./networking.nix
    ./pipewire.nix
    #./systemd-boot.nix
  ];
}
