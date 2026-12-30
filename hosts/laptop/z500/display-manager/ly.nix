{
  ...
}:
{
  services.displayManager = {
    enable = true;
    ly = {
      enable = true;
      x11Support = true;
      #settings = {
      #  tty = 1; # TODO -> manual fix for now, see when it's fixed upstream
      #};
    };
  };
}
