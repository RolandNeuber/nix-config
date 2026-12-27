{ pkgs, ... }:
{
  home.packages = with pkgs; [
    kicad
  ];

  xdg.desktopEntries.kicad = {
    name = "KiCad";
    comment = "Electronic Design Automation";
    exec = "${pkgs.coreutils}/bin/env GDK_BACKEND=x11 ${pkgs.kicad}/bin/kicad %F";
    terminal = false;
    type = "Application";
    categories = [ "Development" "Electronics" ];
  };
}