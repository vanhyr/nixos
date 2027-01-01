{
  pkgs,
  lib,
  ...
}:
let
  #gtk-cursor-theme-pkg = pkgs.colloid-cursors;
  ##gtk-cursor-theme-name = "Colloid-dark-cursors";
  #gtk-cursor-theme-name = "Colloid-cursors";

  gtk-cursor-theme-pkg = pkgs.catppuccin-cursors.mochaBlue;
  gtk-cursor-theme-name = "catppuccin-mocha-blue-cursors";

  gtk-cursor-theme-size = 20;
in
{
  home.pointerCursor = {
    enable = true;
    package = lib.mkDefault gtk-cursor-theme-pkg;
    name = lib.mkDefault gtk-cursor-theme-name;
    size = lib.mkDefault gtk-cursor-theme-size;
    x11 = {
      enable = true;
    };
    gtk = {
      enable = true;
    };
  };
  xsession.enable = true; # TODO -> needed?
}
