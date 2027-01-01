{
  #lib,
  ...
}:
{
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      navigate = true; # use n and N to move between diff sections
      line-numbers = true;
      side-by-side = true;
      true-color = "always";
      #dark = true;
      #features = lib.mkDefault "catppuccin-mocha";
    };
  };
}
