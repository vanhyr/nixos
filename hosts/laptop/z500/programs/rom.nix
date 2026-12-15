{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    rom
  ];
}
