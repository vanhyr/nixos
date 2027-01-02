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
      mgr = {
        ratio = [ 1 4 3 ];
        #ratio = [ 0 5 3 ];
        sort_by = "btime";
        sort_dir_first = true;
        sort_reverse = true;
        #linemode = "size";
        show_hidden = true;
        show_symlink = true;
        #scrolloff = 10;
      };
      preview = {
        wrap = "yes";
        tab_size = 2;
        image_filter = "lanczos3"; # default is triangle
        image_quality = 90; # between 50-90
        image_delay = 30;
        #image_delay = 100; # default is 30
      };
    };
  };
}
