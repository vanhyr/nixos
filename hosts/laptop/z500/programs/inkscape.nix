{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    inkscape
    #inkscape-with-extensions
  ];
}
