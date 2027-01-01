{
  pkgs,
  lib,
  ...
}:
{
  programs.bat = {
    enable = true;
    extraPackages = with pkgs.bat-extras; [
      batdiff
      batman
      prettybat
    ];
    config = {
      #pager = "less";
      pager = "less -FR";
      #pager = "less -FR --mouse";
      style = "numbers,changes,header,grid";
      #style = "numbers,changes,header-filename,header-filesize,grid";
      #style = "numbers,changes,header-filename,header-filesize,rule";
      #map-syntax = [
      #  "*.ino:C++"
      #  ".ignore:Git Ignore"
      #];
      theme = lib.mkDefault "Catppuccin Mocha"; # builtin bat theme
      #theme = lib.mkDefault "catppuccin-mocha"; # manually extracted theme from below
    };
    #themes = {
    #  catppuccin-mocha = {
    #    src = pkgs.fetchFromGitHub {
    #      owner = "catppuccin";
    #      repo = "bat";
    #      rev = "6810349b28055dce54076712fc05fc68da4b8ec0";
    #      hash = "sha256-lJapSgRVENTrbmpVyn+UQabC9fpV1G1e+CdlJ090uvg=";
    #    };
    #    file = "themes/Catppuccin Mocha.tmTheme";
    #  };
    #};
  };
}
