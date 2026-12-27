{ config, ... }:
{
  environment.shellAliases = rec {
    ll = "ls -al";
    switch = "sudo nixos-rebuild switch --flake " + config.custom.flakeLocation;
    update = "nix flake update --flake " + config.custom.flakeLocation + " && " + switch;
    audiodl = "yt-dlp --extract-audio --embed-thumbnail --add-metadata --output \"~/Musik/neu/%(title)s.%(ext)s\"";
  };
}
