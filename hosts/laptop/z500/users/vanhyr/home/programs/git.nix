{
  ...
}:
{
  programs.git = {
    enable = true;
    settings = {
      user = {
        email = "valros20@gmail.com";
        name = "Valentin Ros Duart";
      };
      init = {
        defaultBranch = "main";
      };
      http = {
        postBuffer = 524288000;
      };
      core = {
        pager = "less";
      };
      pull = {
        rebase = true;
      };
      merge = {
        conflictStyle = "diff3";
      };
      diff = {
        colorMoved = "default";
      };
      safe = {
        #directory = "/home/vanhyr/git/nixos";
        directory = "~/git/nixos";
      };
      remotes = {
        all = "gitlab github";
      };
    };
    #includes = [
      #{ path = "~/.config/delta/themes/catppuccin-mocha.gitconfig"; }
      #{ path = "~/.config/delta/delta.gitconfig"; }
    #];
  };
}
