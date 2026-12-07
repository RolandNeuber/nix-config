{ pkgs, ... }:
{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = ".bak";

    users.roland = {
      home.stateVersion = "26.05";
      imports = [
        ./home
      ];
    };
  };
  # since you installed Home Manager via its NixOS module and 'home-manager.useUserPackages' is enabled, you need to add
  environment.pathsToLink = [ "/share/applications" "/share/xdg-desktop-portal" ];
}

