{ config, ... }:
{
  home.shellAliases = rec {
    ll = "ls -al";
    switch = "home-manager switch --flake " + config.custom.flakeLocation;
    update = "nix flake update --flake " + config.custom.flakeLocation + " && " + switch;
  };
}
