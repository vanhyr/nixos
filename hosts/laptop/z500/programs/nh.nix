{
  ...
}:
{
  programs.nh = {
    enable = true;
    flake = "/home/vanhyr/git/nixos/"; # TODO -> change this hardcoded
    clean = {
      enable = false;
      dates = "weekly";
      extraArgs = [
       "--keep-since"
       "30d"
       "--optimise"
      ];
    };
  };
}
