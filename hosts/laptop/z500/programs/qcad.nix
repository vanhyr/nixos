{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    qcad
  ];
}
