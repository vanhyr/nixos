{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    librecad
  ];
}
