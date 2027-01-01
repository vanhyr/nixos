{
  #pkgs,
  ...
}:
{
  programs.yazi = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    enableFishIntegration = true;
    #theme = {
    #};
    #flavors = {
      #catpuccin-mocha-blue = "./flavors/catppuccin-mocha-blue.toml";
    #};
    #extraPackages = with pkgs; [
    #
    #];
    plugins = {

    };
    settings = {
    };
  };
}
